"""Render every material through the plugin and check it.

    python3 tools/check.py            # loudness table + stability sweep
    python3 tools/check.py --trims    # print trim values that equalise loudness

Needs the headless renderer built by tools/build_host.sh. For each material it
reports K-weighted loudness (ITU-R BS.1770, ungated) of the wet signal, peak,
how often the soft ceiling engaged, CPU cost, and the impulse-response T60.
A material further than LUFS_TOL from the target fails. Then the two input
channels are checked against each other, and the sweep runs every material at
11 slider extremes at 48 kHz and at its defaults at 44.1 and 96 kHz (260
renders), failing on a non-finite sample or energy that grows after the input
stops. Hot input reaching the soft ceiling is only noted.
Settings that move while it plays are tools/live_check.py's.
"""
import os
import subprocess
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor

import numpy as np
from scipy.signal import lfilter, resample_poly

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
from analyse import NAMES, load, t60  # noqa: E402
import test_signals  # noqa: E402

RENDER = os.environ.get("RENDER", os.path.join(HERE, "build", "render"))
PLUGIN = os.environ.get("PLUGIN", os.path.join(ROOT, "Reverberator.jsfx"))
LUFS_TOL = 0.3           # the trims land within 0.1; more means the physics moved: --trims
WORKERS = max(1, min(6, (os.cpu_count() or 2) - 2))
TARGET_LUFS = -24.0      # wet level the trims aim for, with the -6 dBFS-peak program


def render(inp, sr, sliders, tmp, moves=()):
    """moves: (frame, slider, value) changes made while it plays."""
    out = os.path.join(tmp, "out.f32")
    args = [RENDER, PLUGIN, inp, out, str(sr)] + [f"{k}={v}" for k, v in sliders.items()]
    args += [f"@{at}:{k}={v}" for at, k, v in moves]
    if os.path.exists(out):
        os.remove(out)                     # never read the last render's output for this one's
    r = subprocess.run(args, capture_output=True, text=True, timeout=600)
    line = r.stderr.strip().splitlines()[-1] if r.stderr.strip() else ""
    cpu = float(line.split("(")[1].split("%")[0]) if "realtime CPU" in line else float("nan")
    y = load(out) if os.path.exists(out) else np.zeros((0, 2))
    if r.returncode == 0 and len(y) != os.path.getsize(inp) // 8:
        return y, cpu, -1                  # cut short
    return y, cpu, r.returncode


def render_alone(inp, sr, sliders, tmp):
    """render() in a folder of its own, so several can run at once."""
    with tempfile.TemporaryDirectory(dir=tmp) as d:
        return render(inp, sr, sliders, d)


def sound(result, what):
    """The samples of a render that must have worked."""
    y, _, rc = result
    if rc != 0 or not len(y) or not np.isfinite(y).all():
        raise SystemExit(f"FAIL {what}: render returned {rc}")
    return y


def lufs(y, sr):
    if sr != 48000:
        y = resample_poly(y, 48000, int(sr), axis=0)
    b1 = [1.53512485958697, -2.69169618940638, 1.19839281085285]
    a1 = [1.0, -1.69065929318241, 0.73248077421585]
    b2 = [1.0, -2.0, 1.0]
    a2 = [1.0, -1.99004745483398, 0.99007225036621]
    z = lfilter(b2, a2, lfilter(b1, a1, y, axis=0), axis=0)
    p = (z ** 2).mean(axis=0).sum()
    return -0.691 + 10 * np.log10(max(p, 1e-20))


def write_input(path, mono, sr):
    if sr != 48000:
        mono = resample_poly(mono, int(sr), 48000)
    np.repeat(mono[:, None], 2, axis=1).astype(np.float32).tofile(path)


def loudness_table(tmp, show_trims):
    """Returns the number of materials off the target. One at a time: it times the CPU."""
    prog = os.path.join(tmp, "program.f32")
    imp = os.path.join(tmp, "impulse.f32")
    write_input(prog, test_signals.program(), 48000)
    write_input(imp, test_signals.impulse(8.0), 48000)
    dry = lufs(load(prog), 48000)
    print(f"dry program: {dry:.1f} LUFS\n")
    print(f"{'material':22s} {'wet LUFS':>9s} {'peak':>6s} {'ceil%':>6s} {'CPU%':>6s} {'T60 s':>6s}")
    trims, failures = [], 0
    for m, name in enumerate(NAMES):
        res = render(prog, 48000, {1: m, 2: 100}, tmp)
        y, cpu = sound(res, name), res[1]
        L = lufs(y, 48000)
        ceil = 100.0 * np.mean(np.abs(y) > 0.9)
        yi = sound(render(imp, 48000, {1: m, 2: 100, 8: 0}, tmp), name)
        T = t60(yi[100:].mean(axis=1), 48000)
        print(f"{name:22s} {L:9.1f} {np.abs(y).max():6.3f} {ceil:6.2f} {cpu:6.1f} {T:6.2f}")
        if abs(L - TARGET_LUFS) > LUFS_TOL:
            failures += 1
            print(f"FAIL {name}: {L:.2f} LUFS, not {TARGET_LUFS:.0f} +/- {LUFS_TOL}")
        trims.append(TARGET_LUFS - L)
    if show_trims:
        print("\nsuggested additional trims (dB):")
        print(", ".join(f"{t:+.1f}" for t in trims))
    print(f"\nloudness: {failures} failure(s)")
    return failures


def stereo(tmp):
    """Left only, right only and opposite polarity: the material is driven by
    left + right, and the dense field also by left - right."""
    x = test_signals.impulse(2.0)
    zero = np.zeros_like(x)
    paths = {}
    for k, (l, r) in {"L": (x, zero), "R": (zero, x), "both": (x, x), "opp": (x, -x)}.items():
        paths[k] = os.path.join(tmp, k + ".f32")
        np.stack([l, r], axis=1).astype(np.float32).tofile(paths[k])
    with ThreadPoolExecutor(WORKERS) as pool:
        jobs = {(m, k): pool.submit(render_alone, p, 48000, {1: m, 2: 100, 8: 0}, tmp)
                for m in range(len(NAMES)) for k, p in paths.items()}
        out = {(m, k): sound(j.result(), f"{NAMES[m]} {k}") for (m, k), j in jobs.items()}
    db = lambda y: 10 * np.log10((y ** 2).sum() + 1e-20)  # noqa: E731
    failures = 0
    print(f"\n{'level against both sides (dB)':30s} {'left':>6s} {'right':>6s} {'opposite':>9s}")
    for m, name in enumerate(NAMES):
        ref = db(out[m, "both"])
        L, R, O = (db(out[m, k]) - ref for k in ("L", "R", "opp"))
        print(f"{name:30s} {L:6.1f} {R:6.1f} " + (f"{O:9.1f}" if O > -100 else "   silent"))
        # one side alone is half the drive (-6 dB), and more where the dense field adds the side
        if min(L, R) < -7 or max(L, R) > 1 or abs(L - R) > 3:
            failures += 1
            print(f"FAIL {name}: one side alone comes out wrong")
    print(f"\nstereo: {failures} failure(s)")
    return failures


def sweep(tmp):
    """Extremes and sample rates: nothing may blow up."""
    cases = [
        {3: 25}, {3: 400}, {4: 400}, {4: 10}, {5: 100}, {5: -100},
        {6: 12}, {6: -12}, {8: 100}, {8: 0}, {3: 400, 4: 400, 6: -12},
    ]
    x = 1.8 * test_signals.program(tail=2.0)    # hot: peaks near -1 dBFS
    progs = {}
    for sr in (44100, 48000, 96000):
        progs[sr] = os.path.join(tmp, f"prog{sr}.f32")
        write_input(progs[sr], x, sr)

    def one(job):
        sr, m, c = job
        y, _, rc = render_alone(progs[sr], sr, {1: m, 2: 100, **c}, tmp)
        what = f"{NAMES[m]} sr={sr} {c}"
        if rc != 0 or not len(y) or not np.isfinite(y).all():
            return True, f"FAIL {what}: render returned {rc}, or broken samples"
        # an unstable loop keeps gaining energy after the input stops;
        # a merely long decay (minutes, at the extremes) does not
        n = int(0.25 * sr)
        early, late = (np.sqrt(np.mean(p ** 2)) for p in (y[-4 * n:-3 * n], y[-n:]))
        if late > 1.1 * early + 1e-6:
            return True, f"FAIL {what}: runaway"
        pinned = np.mean(np.abs(y) > 0.99)
        if pinned > 0.001:
            return False, f"note {what}: hot input reaches the soft ceiling ({100 * pinned:.2f}% of samples)"
        return False, ""

    jobs = [(sr, m, c) for sr in progs for m in range(len(NAMES)) for c in (cases if sr == 48000 else [{}])]
    failures = 0
    with ThreadPoolExecutor(WORKERS) as pool:
        for bad, line in pool.map(one, jobs):
            failures += bad
            if line:
                print(line)
    print(f"\nsweep: {failures} failure(s) in {len(jobs)} renders")
    return failures


if __name__ == "__main__":
    with tempfile.TemporaryDirectory() as tmp:
        failures = 0
        if "--sweep-only" not in sys.argv:
            trims = "--trims" in sys.argv
            off = loudness_table(tmp, trims)
            failures += 0 if trims else off     # with --trims, being off is why you are here
            failures += stereo(tmp)
        if "--no-sweep" not in sys.argv:
            failures += sweep(tmp)
        sys.exit(1 if failures else 0)

"""What happens when a control moves while sound is playing.

    python3 tools/live_check.py            # must report 0 failure(s)
    PLUGIN=/path/to/old.jsfx python3 tools/live_check.py    # the same, on another version

check.py renders fixed settings only, and missed three faults that needed a
change mid-render. This moves sliders during the render (render's
"@frame:slider=value") and checks that:

1. a material rings the same after another one as it does fresh;
2. Decay does what it says to the dense field, and set live it ends up where
   it does when set from the start;
3. a control the README calls smooth doesn't click.
Needs tools/build/render (tools/build_host.sh), numpy and scipy.
"""
import os
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor

import numpy as np
from scipy.signal import butter, sosfilt

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from analyse import NAMES, t60  # noqa: E402
from check import render  # noqa: E402

SR = 48000
CLING, HANDPAN, FOIL = 16, 13, 15
WORKERS = max(1, min(6, (os.cpu_count() or 2) - 2))


def play(tmp, x, sliders, moves=()):
    """x: mono or stereo input; moves: (frame, slider, value)."""
    x = np.asarray(x, np.float32)
    if x.ndim == 1:
        x = np.repeat(x[:, None], 2, axis=1)
    with tempfile.TemporaryDirectory(dir=tmp) as d:
        inp = os.path.join(d, "in.f32")
        x.tofile(inp)
        y, _, rc = render(inp, SR, sliders, d, moves)
    if rc != 0 or len(y) != len(x) or not np.isfinite(y).all():
        raise RuntimeError(f"render failed: rc={rc} {sliders} {moves}")
    return y


def peak_hz(y, lo, hi):
    n = 1 << 20
    X = np.abs(np.fft.rfft(y.mean(axis=1) * np.hanning(len(y)), n))
    f = np.fft.rfftfreq(n, 1 / SR)
    k = (f > lo) & (f < hi)
    return float(f[k][np.argmax(X[k])])


# ---- 1. switching material -------------------------------------------------
def switch_input(driven, fade=False):
    x = np.zeros(3 * SR)
    if driven:
        n = 24064
        x[:n] = 0.8 * np.sin(2 * np.pi * 100 * np.arange(n) / SR)
        if fade:                                # quiet at the input when the switch comes,
            x[:n] *= np.clip((18000 - np.arange(n)) / 2400, 0, 1)   # so only the engines remember
    x[SR] = 0.5
    return x


def switch_pitch(tmp, before):
    s = {2: 100, 8: 100}
    if before is None:
        y = play(tmp, switch_input(False), {1: HANDPAN, **s})
    else:
        y = play(tmp, switch_input(True), {1: before, **s}, [(24064, 1, HANDPAN)])
    return peak_hz(y[SR:], 130, 170)


def switch_same(tmp, m, before):
    """Level of what differs from a fresh instance, dB below the fresh ring."""
    s = {2: 100, 8: 0}                          # no drive: rattle and crackle are random
    fresh = play(tmp, switch_input(False), {1: m, **s})[SR:]
    # driven hard, then the drive is taken off with the switch
    after = play(tmp, switch_input(True, True), {1: before, 2: 100, 8: 100},
                 [(24064, 1, m), (24064, 8, 0)])[SR:]
    return 10 * np.log10(np.sum((after - fresh) ** 2) / np.sum(fresh ** 2) + 1e-20)


# ---- 2. decay --------------------------------------------------------------
def decay_time(tmp, m, decay, live):
    secs = 14 if decay > 100 else 6
    x = np.zeros(secs * SR)
    x[SR] = 0.5
    s = {1: m, 2: 100, 8: 0}
    y = play(tmp, x, s, [(SR // 2, 4, decay)]) if live else play(tmp, x, {**s, 4: decay})
    return t60(y[SR:].mean(axis=1), SR)


PIPES = (111.36, 103.28)      # Hz: the two PVC pipes, left and right, from their lengths


def pipe_pitch(tmp, decay):
    x = np.zeros(3 * SR)
    x[100] = 0.5
    y = play(tmp, x, {1: 4, 2: 100, 8: 0, 4: decay})
    # each side also hears a quarter of the other: take it out
    a, b = y[:, :1] - 0.25 * y[:, 1:], y[:, 1:] - 0.25 * y[:, :1]
    return peak_hz(a, 60, 160), peak_hz(b, 60, 160)


# ---- 3. clicks -------------------------------------------------------------
HP = butter(6, 6000, "high", fs=SR, output="sos")
SMOOTH = {   # slider: (name, from, to)
    2: ("Mix", 20, 100), 4: ("Decay", 100, 400), 5: ("Brightness", -50, 50),
    7: ("Pre-Delay", 0, 103), 8: ("Drive", 0, 60), 9: ("Width", 0, 150),
    10: ("Low Cut", 20, 300), 11: ("High Cut", 20000, 2000), 12: ("Output", 0, -12),
}


CLICK_ON = (5, 7, 0)          # glass, car panel, fence: between them, every engine
CLICK_DB = -50.0              # louder than this fails


def click(tmp, m, slider, up=True):
    """A 330 Hz tone in a steady state, then one abrupt move: the loudest thing
    above 6 kHz just after it, over what is there before and once settled (a rattle
    has highs of its own), dB below the wet tone."""
    _, a, b = SMOOTH[slider]
    if not up:
        a, b = b, a
    at = 2 * SR + 137
    n = np.arange(3 * SR)
    x = 0.25 * np.sin(2 * np.pi * 330 * n / SR) * np.minimum(1, n / 4800)
    s = {1: m, 2: 100, 8: 0, slider: a}
    y = play(tmp, x, s, [(at, slider, b)]).mean(axis=1)
    h = np.abs(sosfilt(HP, y))
    ref = np.abs(y[at - 4800:at + 9600]).max()
    steady = max(h[at - 9600:at - 10].max(), h[at + 24000:].max())
    return 20 * np.log10(max(0, h[at - 10:at + 4800].max() - steady) / ref + 1e-7)


def main():
    fails = []
    with tempfile.TemporaryDirectory() as tmp, ThreadPoolExecutor(WORKERS) as pool:
        go = lambda f, *a: pool.submit(f, tmp, *a)  # noqa: E731
        pitch = {b: go(switch_pitch, b) for b in (None, CLING, 8, 3)}
        same = {(m, b): go(switch_same, m, b) for m in range(20) for b in (CLING, 3)
                if m != b and m != FOIL}         # foil crinkles at random: never twice the same
        dec = {(m, d, l): go(decay_time, m, d, l) for m in (15, 17, 7) for d in (10, 100, 400)
               for l in (False, True)}
        pipe = {d: go(pipe_pitch, d) for d in (200, 400)}
        clk = {(m, k, u): go(click, m, k, u) for m in CLICK_ON for k in SMOOTH for u in (True, False)}

        fresh = pitch[None].result()
        print(f"1. Steel Handpan's D3, fresh: {fresh:.2f} Hz")
        for b in (CLING, 8, 3):
            f = pitch[b].result()
            bad = abs(f - fresh) > 0.5
            print(f"   after {NAMES[b]:12s} {f:.2f} Hz{'   FAIL' if bad else ''}")
            bad and fails.append(f"handpan after {NAMES[b]}: {f:.2f} Hz")
        worst = sorted(((v.result(), m, b) for (m, b), v in same.items()), reverse=True)
        print("   what differs from a fresh instance after a switch, dB below the ring (worst five):")
        for v, m, b in worst[:5]:
            print(f"   {v:7.1f}  {NAMES[m]} after {NAMES[b]}")
        fails += [f"{NAMES[m]} differs after {NAMES[b]}: {v:.1f} dB" for v, m, b in worst if v > -40]

        print("\n2. T60 in seconds        10%   live |  100%   live |  400%   live")
        for m in (15, 17, 7):
            t = {(d, l): dec[m, d, l].result() for d in (10, 100, 400) for l in (False, True)}
            print(f"   {NAMES[m]:20s}" + " |".join(f"{t[d, False]:6.2f} {t[d, True]:6.2f}" for d in (10, 100, 400)))
            if not t[400, False] > 2.5 * t[100, False]:
                fails.append(f"{NAMES[m]}: 400% Decay lasts only {t[400, False] / t[100, False]:.1f}x as long")
            # (foil's crinkles follow the input's envelope, not Decay, and outlast 10%)
            if m != FOIL and not t[10, False] < 0.4 * t[100, False]:
                fails.append(f"{NAMES[m]}: 10% Decay is still {t[10, False] / t[100, False]:.2f}x as long")
            for d in (10, 400):
                if abs(t[d, True] / t[d, False] - 1) > 0.05:
                    fails.append(f"{NAMES[m]}: {d}% Decay set live gives {t[d, True]:.2f} s, not {t[d, False]:.2f}")

        for d in (200, 400):
            f = pipe[d].result()
            print(f"   PVC Pipe's two notes at {d}% Decay: {f[0]:.1f}, {f[1]:.1f} Hz")
            if max(abs(f[i] - PIPES[i]) for i in (0, 1)) > 1.5:
                fails.append(f"PVC Pipe at {d}% Decay: {f[0]:.1f}, {f[1]:.1f} Hz, not {PIPES[0]}, {PIPES[1]}")

        print("\n3. Click after an abrupt move, dB below the tone (up / down)")
        print("   " + " " * 12 + "".join(f"{NAMES[m]:>20s}" for m in CLICK_ON))
        for k, (name, _, _) in SMOOTH.items():
            row = [(clk[m, k, True].result(), clk[m, k, False].result()) for m in CLICK_ON]
            print(f"   {name:12s}" + "".join(f"{u:12.1f} /{d:6.1f}" for u, d in row))
            for m, r in zip(CLICK_ON, row):
                if max(r) > CLICK_DB:
                    fails.append(f"{name} clicks on {NAMES[m]}: {max(r):.1f} dB")
    print("\n" + "\n".join("FAIL " + f for f in fails) if fails else "")
    print(f"live changes: {len(fails)} failure(s)")
    return fails


if __name__ == "__main__":
    sys.exit(1 if main() else 0)

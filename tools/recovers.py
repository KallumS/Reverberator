"""What no sound is (not a number, infinite, absurdly loud) must not stay in the material.

    python3 tools/recovers.py

A plug-in before this one can send a sample that isn't a number, or a jump of
a million. A feedback loop never lets go of one, so the reverb was silent, or
noise, until the project was loaded again. Each material is sent one such
sample among silence, then a click: from half a second on nothing broken may
come out, and the click must ring as it does with nothing before it.
Needs tools/build/render (tools/build_host.sh) and numpy.
"""
import os
import subprocess
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
RENDER = os.environ.get("RENDER", os.path.join(HERE, "build", "render"))
PLUGIN = os.path.join(os.path.dirname(HERE), "Reverberator.jsfx")
SR = 48000


def play(tmp, material, bad):
    x = np.zeros((SR * 2, 2), np.float32)
    if bad is not None:
        x[1000] = bad
    x[SR] = 0.8
    name = os.path.join(tmp, f"{material}_{bad}")
    x.tofile(name + ".in")
    # no drive: the rattles and crinkles are random
    subprocess.run([RENDER, PLUGIN, name + ".in", name, str(SR), f"1={material}", "2=100", "8=0"], capture_output=True)
    return np.fromfile(name, np.float32).reshape(-1, 2)


def material(tmp, m):
    good = play(tmp, m, None)[SR:]
    said = []
    for bad in (float("nan"), float("inf"), float("-inf"), 1e30):
        y = play(tmp, m, bad)
        if not np.isfinite(y[SR // 2:]).all():
            said.append(f"material {m}: {bad} never leaves it")
        elif not np.isfinite(y).all():
            said.append(f"material {m}: {bad} comes out")
        elif bad != 1e30 and np.abs(y[SR:] - good).max() > 0.01 * np.abs(good).max():
            said.append(f"material {m}: after {bad} a click rings differently")
        elif bad == 1e30 and np.abs(y).max() > 1.001:
            said.append(f"material {m}: {bad} comes out at {np.abs(y).max():g}")
    return said


if __name__ == "__main__":
    with tempfile.TemporaryDirectory() as tmp, ThreadPoolExecutor(3) as pool:
        said = [s for one in pool.map(lambda m: material(tmp, m), range(20)) for s in one]
    print("\n".join(said))
    print(f"FAILURES: {len(said)}")
    sys.exit(1 if said else 0)

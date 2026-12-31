# CLAUDE.md

**Branches.** `main` (this branch) is the REAPER version only. The VST3 and
CLAP plugins live on `plugin`, which is `main` with the plugin added on top:
work on the REAPER version goes here and is merged into `plugin`
(`git merge main`); `plugin` is never merged into `main`. So `plugin/`,
its workflow and the notes below about building the plugin are on `plugin`.

Working notes for Reverberator: a JSFX reverb that sends audio through
physical models of odd materials. The user is not a programmer: explain
results in plain language, and keep `README.md` readable for them.

Where things are documented:

- `README.md` — for the user: install, controls, what each material sounds like.
- `docs/MATERIALS.md` — how each material's physics was arrived at, with numbers.
- `docs/PHYSICS.md` — formulas, reference tables, known simplifications.
- `docs/adr/` — one record per design decision. Read before changing a
  design rule below; write a new record when making a new one.
- `docs/SESSION-LOG.md` — the build history: measurements and dead ends.
  Check it before re-measuring or re-trying something; append to it for
  substantial work.
- This file — the traps.

## Layout

```
Reverberator.jsfx      the plugin: physics helpers, 20 material setups, 3 engines
docs/MATERIALS.md      per-material derivations
docs/PHYSICS.md        formulas, derived and measured values, simplifications
docs/adr/              architecture decision records 0001-0016 (index in README.md)
docs/gui.png           interface screenshot used by README (regenerate with tools/build/gui)
docs/gui-bone.png      interface with Bone selected, used by MATERIALS.md §6.4
docs/SESSION-LOG.md    session history
tools/build_host.sh    builds a headless JSFX host (ysfx) into tools/build/
tools/render.cpp       raw float32 stereo in -> out through the plugin
tools/inspect.cpp      dump plugin variables/memory after N blocks
tools/gui.cpp          run @gfx headlessly: draw to an image, simulate mouse, print sliders/vars
tools/gui_png.py       convert gui's raw BGRA output to PNG
tools/gui_check.py     simulated-mouse tests of the interface (must report 0 failures)
tools/check.py         loudness table (fails past 0.3 dB), stereo check, trim suggestions, stability sweep
tools/live_check.py    sliders moved mid-render: material switches, Decay, clicks (0 failures)
tools/recovers.py      what isn't a number never stays in a material (0 failures)
tools/render_demos.py  WAV demos of every material
tools/spectrograms.py  impulse-response spectrogram grid
tools/test_signals.py  synthesised drum + pluck program
tools/analyse.py       IR metrics (T60, centroid) and the material names list
demos/                 rendered WAVs, git-ignored (tools/render_demos.py demos)
plugin/                the VST3/CLAP plugin: the .jsfx in a JUCE wrapper run by ysfx (ADR 0018)
.github/workflows/plugin.yml   builds, validates and zips the plugins on a Mac runner
```

Python tools need numpy, scipy and matplotlib. The tools default to
`tools/build/render`; override with `RENDER=/path/to/render`.

## Related repositories

Both are the user's, and both were used as physics references:

- **KallumS/Trombolese** (public): air-column physics (boundary-layer loss,
  end correction) and the waveguide lessons — ADR 0005, 0006.
- **KallumS/Wind-Instrument-Creator** (private): a JSFX instrument builder
  sharing this project's methods; its material table supplied bone's
  constants (E 18 GPa, ρ 1900, rough-bore factor 1.6).

## Commands

```bash
tools/build_host.sh                       # ~30 s, needs cmake + g++
python3 tools/check.py --no-sweep         # ~1 min: loudness/peak/CPU/T60 table
python3 tools/check.py                    # + the sweep, 260 renders: 20 materials x 11 extremes at 48 kHz, defaults at 44.1 and 96
python3 tools/check.py --sweep-only       # the sweep alone
python3 tools/live_check.py               # ~1 min: controls moved while it plays; after any change to the engines
python3 tools/check.py --trims --no-sweep # after any physics change
python3 tools/gui_check.py                # ~10 s: after any change to @gfx
plugin/build.sh                           # VST3 + CLAP into plugin/out (~10 min first time)
EXTRA_TARGETS=jsfx_state_check plugin/build.sh && plugin/build/jsfx_state_check   # saved state round-trips
```

Run the sweep in the background. It must report `0 failure(s)`. "note" lines
(hot input reaching the soft ceiling at extreme settings) are expected.

## Changing or adding a material

1. Edit its block in `setup_material()`; keep the comment above it stating
   the object, its dimensions and why it sounds the way it does. Add a new
   material at the end of the Material slider list (and its range) and of
   `NAMES` in `tools/analyse.py`, with a `trim_tab` entry (and the loop that
   zeroes the table), name and description string slots (100+i, 150+i) and
   the tile loop count in @gfx. The grid is 5 x 4 and now full: a 21st
   material needs a new layout row.
2. Read the derived values back (`tools/build/inspect`) and compare with a
   hand calculation.
3. Look at it: `python3 tools/spectrograms.py out.png` (add `8=0` to exclude
   Drive effects), then view the PNG.
4. Re-run trims twice: `check.py --trims --no-sweep`, apply, repeat.
5. If it has rattle/shimmer, measure the nonlinear share at Drive 30/60/100 %
   (method in SESSION-LOG §11) and set `rat_ref`.
6. Run the full sweep in the background.
7. Update `docs/MATERIALS.md`, the tables in `docs/PHYSICS.md` and
   `README.md`, and ADR 0014 if it is a new interpretation.

## EEL2 traps (all of these bit) — ADR 0010

- **Variable names are case-insensitive.** `wgM` (a signal) and `WGM` (the
  waveguide table's base address) were the same variable; once the piano's 24
  strings summed past 1.0 the table address moved and the plugin overwrote
  itself — silent until then, 450x slower than realtime after. Memory-map
  constants now have long unambiguous names (`WG_BASE`, `MOD_BASE`...). Never
  name two things that differ only in case, including a function's locals
  against each other (`d`/`D`, `k`/`K`).
- **No scientific notation.** `1.5e-5` is a syntax error. Write decimals.
- **Functions are inlined, variables not declared `local` are global.**
- Compiling is not evidence. Render it (`tools/build/render`) and look.

## GUI (@gfx) rules — ADR 0016

- **@gfx runs on the UI thread and shares every variable with the audio
  code.** Every variable it uses is prefixed `ui_`. Function `local()`s are
  kept per code section (so they are not the risk), but any *global* a
  function touches is shared, so the GUI calls only `ui_` functions, which
  touch only `ui_` globals. Read engine memory, never write it.
- **Moving a slider from @gfx does not run @slider.** Use `ui_setslider()`,
  which calls `slider_automate` and sets `ui_changed`; `@block` then runs
  `apply_params()`.
- Sliders are hidden with a `-` prefix on their names; keep it on any new
  slider, and add a knob or control for it in the GUI.
- `mouse_wheel` is 120 per notch in REAPER; ysfx (and so `tools/build/gui`)
  uses 512.
- **Text follows Apple's writing guidelines** (ADR 0017): title-style names,
  slider names and tiles; sentence-case descriptions and hints; curly quotes,
  em dashes; "Shift-drag" spelled out. Never reorder an enum list to rename it.
- Check GUI changes by rendering:
  `tools/build/gui Reverberator.jsfx out.bgra 760 480 2 1=<material>` then
  `python3 tools/gui_png.py out.bgra 1520 960 out.png`, and look at it.
  Simulate clicks with `EVENTS="x,y,buttons;..."` and check engine variables
  with `VARS=`.

## Facts checked against the official JSFX reference

The user supplied REAPER's JSFX Programming Reference and API list (not
committed: they are REAPER's documents). Points that matter here:

- `@init` runs on load, sample-rate change **and every transport start**, and
  all variables and memory are zeroed before it (unless `@serialize` exists).
  So every table must be rebuilt in `@init`, and pressing play restarts the
  tail — expected. `@slider` always runs after `@init`.
- `==` and `!=` compare with a 0.00001 tolerance; `&&`/`||` and `|`/`&`/`~`
  have equal precedence within each group — parenthesise mixtures.
- Memory index = value + 0.00001, truncated: index with integers.
- Functions may call only functions declared *before* them; 0–40 parameters;
  `local()`s persist across calls and are kept per code section.
- `slider_automate(mask[, end_touch])`: mask bit n−1 for slider n;
  `end_touch` (6.74+) closes a touch-automation pass — call it when a GUI
  gesture ends (`ui_endtouch`).
- `gfx_setfont` sizes must be 8–100; `gfx_drawstr` clips to its box unless
  flag 256; `mouse_cap` 8 = Shift, 4 = Ctrl/Cmd, 16 = Alt/Option;
  `mouse_wheel` is 120 per notch and must be reset by the script;
  `gfx_ext_retina` doubles `gfx_w/gfx_h` on macOS only; `gfx_ext_flags & 1`
  means embedded in the track/mixer panel.
- `gfx_rect`'s 5th argument (filled) is optional and defaults to filled; we
  omit it.

## Design rules

- **Nothing is fed back into the engine that drives it through a
  nonlinearity.** Rattle may read the waveguides/FDN/modes and write to the
  modes or the output, but a material that rattles *from* the modes must not
  rattle *into* them. That is what keeps every material unconditionally
  stable (all loops are lossy-linear; nonlinear paths are feed-forward). ADR 0008.
- **Tune loops by phase, not by length.** Every filter in a loop adds phase;
  `wg_make` solves the integer delay + Thiran fraction so the total phase at
  the fundamental is 2π (π for an inverting loop). This is the Trombolese
  lesson, and so is distributing dispersion through the loop. ADR 0006.
- **Loss filters are fitted at DC and one high frequency**, never at two
  non-zero frequencies: fitting away from DC can put the DC gain above 1. ADR 0006.
- **Dispersion has a budget.** A first-order allpass has π radians to spend in
  total. Clamp its coefficient (`disp_lim`) or the delay piles up in the bass
  and the "pew" disappears; stretch it (z^-K) to spend the budget in the band
  that matters, and low-pass the loop input to hide the images. ADR 0005.
- **FDN total delay = modal density**, capped at 0.3 x T60 (once modes
  overlap, longer lines only make discrete echoes). ADR 0004.
- **Normalisation is analytic and exact for loops** (`loop_energy`), measured
  for the FDN (`FDN_E_CAL = 0.65`), then per-material trims (`trim_tab`) from
  `check.py --trims`. Any physics change moves loudness: re-run the trims,
  iterate twice (the soft ceiling compresses loud cases on the first pass). ADR 0007.
- Normalisation is computed at default Decay/Brightness (pass 1 of
  `rebuild`), so those controls still change level the way a real reverb does.
- Allocation happens only when Material, Size or Tuning change. Pass 2 must
  create waveguides and modes in exactly the same order as pass 1; it reuses
  their buffers by index. ADR 0011.
- **Nothing Decay or Brightness changes may change a line's length for want of
  room**: the losses are fitted to the length asked for, so a clamped line
  decays, or is tuned, wrong. Network lengths come from Size only.
- **State outside the pool is cleared in `rebuild(1)`.** A new engine variable
  that lasts from sample to sample goes in that list, or one material leaks
  into the next.
- **A control that isn't a rebuild glides**: set a target in `update_io()` and
  move to it in `@sample` (`rat_g`, `cut_n`, `loss_move`, `pd_x`). ADR 0020.

## Measurement traps

- **`pkill -f <pattern>` kills its own shell** when the pattern is in the
  command line. It did, once, here too.
- The runaway test compares tail energy late vs early *after the input stops*.
  At the extremes (Size 400 %, Decay 400 %, Tuning −12) decays last minutes,
  so "still loud at the end" is not instability. ADR 0013.
- `inspect` prints memory with `%.6g`; recovering a very low mode frequency
  from its `2r cos θ` coefficient loses precision there. Don't chase it.

## The plugin (ADR 0018)

- `plugin/` wraps `Reverberator.jsfx` unchanged; there is nothing to port
  when the JSFX changes. The wrapper source is shared with Instrument
  Creator: change it in both.
- **A new slider is a new host parameter**, ID `slider<n>`: append sliders,
  never renumber, or saved projects and automation point at the wrong one.
- The GitHub archive host is blocked from the cloud container; `build.sh`
  clones JUCE and ysfx with git for that reason.
- CI cannot hand artifacts or logs to the container as files; the workflow
  pushes its screenshot to a throwaway `ci-screenshots` branch, which can be
  fetched with git.

## Themes and fades

The window is drawn in one of twenty themes, chosen in Options → Theme (0019),
and what a click changes fades. The `kt_…` functions hold both. Colours stay
written in the house scheme and are turned as they're set, so **every new
`gfx_set` or `gfx_r = …` goes through the function that ends with
`kt_turn()`**. `kt_begin()` starts a frame and `kt_end()` ends it; images 126
and 127 are theirs. New sliders go after Theme and Fades. `kt_host` set by the
host (Kalibre) means it does both itself. The code is the same in the whole
family: change it everywhere or nowhere.

## The Ableton device (branch `ableton`)

`ableton/` is Reverberator as a Max for Live audio effect, for Live 12.1 or later (it runs on Max 9's JavaScript, in a `[v8ui]`). It is on this branch only: `ableton` is `main` with the device added, as `plugin` is `main` with the plugin added, so REAPER work goes on `main` and is merged in (`git merge main`). `ableton/README.md` is the musician's guide to it.

- **Build**: `python3 ableton/kit/build.py ableton/device.json` writes the `.amxd`, the `.maxpat` and the bundle `Reverberator.js`; with `--check` it fails if they are stale. Rebuild after any change to the code it carries, the kit or `device.json`, and commit what it writes: the user copies those files straight into Live.
- **Test**: `node --test ableton/tests/test_device.js`, on a pretend Max and a pretend Live set (`ableton/kit/test/max.js`). It takes about five to ten minutes. In a test of your own, move the runtime's sliders with `setSlider`: `setSliderByIndex` doesn't run `@slider`.
- **Picture**: `node ableton/window.js` redraws `ableton/window.png` (a material chosen), the picture in both READMEs, from the device's own drawing code on that pretend Max; it needs Playwright's Chromium. Redraw it after any change to what the device shows, and look at it.
- **The kit is shared.** `ableton/kit/` is the same in all eighteen family repositories with a device: change it in one, copy it to all, rebuild and test each. `ableton/kit/runtime/` is Middaw's `runtime/`, copied unchanged - fix Middaw, then copy. `ableton/kit/VENDORED.md` has the commits.
- **Not yet opened in Live.** Everything is tested against stand-ins for Max and the Live Object Model; say so rather than claim it works in Live.
- **The sound is `Reverberator.jsfx`'s DSP translated to gen~** by `ableton/kit/jsfx2gen.js` at build time; the window is the JSFX's own, on Middaw's runtime, sending every slider to gen~. The tests read the gen~ code back out of the built device and run it as JavaScript beside the runtime, sample for sample. **gen~ itself has not compiled it yet**: the first time it opens in Max is the first real test.
- The EEL2 traps above bind the translator too, and one more: gen~'s memory is fixed when the device is built (`memory` in `device.json`), and a test fails if what the plug-in can reach is ever larger. A change to the DSP that grows a buffer may need it raised.
- `ableton/look.js` sets `kt_host`, so the window has no themes, fades or Options button in Live (0021).
- The window's copy of the plug-in hears no audio, so anything it draws from the sound (a meter, a scope) stays still.
- The VST3/CLAP plugin on `plugin` also runs in Live, compiled and validated; this device is the Live-native alternative.
- **The colours are Live's**: `ableton/kit/palette.js`, after Ableton Live 8's default theme (Starting Blocks' experiment of 18 September 2026, commit 2765b0a3): neutral greys, an amber accent, every word 7:1, ink on every button. `Palette.tone` translates the script's colours as the window draws: the house scheme's one for one, its yellow to the amber, any other grey made neutral at the same brightness, other colours left alone. So nothing in the script changes for Live, and a new house colour in it needs a line in `HOUSE`. `kit/test/palette_suite.js` (run by `tests/test_device.js`) holds the contrast. The REAPER version keeps the house scheme.

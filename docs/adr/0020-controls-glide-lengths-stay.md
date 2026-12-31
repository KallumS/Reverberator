# 0020. Controls glide, line lengths stay, and a new object starts clean

- Status: Accepted
- Date: 2026-12-29

## Context

`check.py` renders fixed settings. An outside review moved controls while
sound played and found faults it could not see; `tools/live_check.py`, written
to reproduce them, found more:

- The pitch bend of a struck membrane outlived it. Only materials that glide
  update it, but every material's modes read it: a Steel Handpan chosen after
  a driven Cling Film or Leather played D3 at 155.4 Hz, not 146.8.
- The dense field's length followed Decay (through the cap of 0004), but its
  memory was allocated at default Decay. Above 100 % the line was cut to fit
  after its losses had been fitted to the longer one: foil at 400 % rang 1.1
  times as long as at 100 %. Below 100 % the lines jumped shorter, a click.
- The PVC pipe's loops ran out of room the same way. A longer decay makes the
  loss filter's own delay smaller and the line makes up for it, by more than
  the 8 spare samples: at 400 % Decay it played 126 and 117 Hz, not 111 and 103.
- Pre-Delay, Drive, Low Cut and High Cut jumped, and the cuts started from
  whatever their filters last held. Decay and Brightness stepped the loops' gain.

## Decision

1. `rebuild(1)` clears what the engines remember outside the pool: glide,
   shimmer, rattle and the filters inside the engines. The input and output
   filters follow the sound, not the object, and stay.
2. Decay never changes the dense field's lengths: 0004's cap uses the
   object's own T60. Waveguides are allocated room for all of the loss
   filter's delay.
3. Every control but Material, Size and Tuning glides over about 20 ms. Pre-Delay
   crossfades two taps. The cuts always run, "off" being the filter that
   passes everything, and their coefficients slide; so do the loops' loss
   filters. A mix of two stable filters of these kinds is stable.

## Consequences

- At default settings nothing changes: every material renders the same to
  −170 dB, and the trims stand.
- Saved projects change where the faults were. Above 100 % Decay, foil rings
  longer and the PVC pipe is in tune. Below 100 %, the materials whose
  network the cap had been shortening (foil, car panel, tin roof, ice, barrel)
  are up to 4 dB quieter at 50 %, in step with the others.
- At very low Decay those networks are sparser than before: 0004's cap no
  longer follows Decay down.

## Alternatives considered

- Fit the losses after shortening the line: right for a fixed setting, but
  400 % would still be tied to the room allocated at 100 %, and moving
  Decay would still jump.
- Allocate for 400 % Decay: the lines would still jump as Decay moves.

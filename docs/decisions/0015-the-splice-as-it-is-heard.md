# 0015 - Level, phase and length are judged on what is heard at the splice

- **Date:** 2026-12-29
- **Status:** Accepted. Amends 0003, 0004, 0005 and 0013.

## Context

An outside review found four faults, each made to happen again in a test
before it was fixed:

- **Loud peaks.** Match level measured the borrowed attack only up to the
  splice. A louder peak just inside the crossfade was turned up by the same
  amount: the review got +21.9 dBFS from a body peaking at -6.
- **Needless shifts.** Align phase compared left plus right. A sound whose
  sides are opposite sums to silence, every shift scored nothing, and the
  first one tried (-2.5 ms) won.
- **Silence.** An attack sample shorter than the attack length left a hole
  before the body.
- **Short files.** `MAXLEN` was applied to the file's own frames, before its
  rate was converted, so a 96 kHz file in a 48 kHz project was cut at half
  the length there was room for.

## Decision

- **Order.** Fit the splice inside the attack sample, line up, snap, measure
  how alike the two are again, and only then work out the gain.
- **Level.** Both peaks are measured as heard: whole up to the splice, then
  as the crossfade turns them down. Match level turns up by 24 dB at most;
  Attack trim can add to that.
- **Phase.** Left is compared with left and right with right. The body stays
  where it is when that is as good (within 0.001), when the best likeness is
  under 0.25, or when either sound is 60 dB below its peak there.
- **Snapping** adds the two sides' distances from zero, not the sides.
- **Short attack samples.** The splice and crossfade shorten to fit, keeping
  at least three quarters of what there is whole. The window shows both
  ("30.0 → 7.5 ms").
- **Loading** converts a piece at a time. Pieces overlap by 2048 frames, far
  longer than the low-pass takes to settle, so the joins can't be heard. A
  file still too long is marked "(cut)", and dropping it says so.
- **Peak.** The result's peak is shown beside its name, in the warning colour
  above 0 dB, and Print warns too.
- **Recomputing** happens only when a parameter that shapes the results has
  changed.

## Not done, and why

- **An option to keep the silence.** It was a fault, not a feature anyone
  asked for, and it would cost a control.
- **REAPER's own rate conversion** (`file_riff` with `'rqsr'`). It needs
  REAPER 6.29 and can't be tested outside REAPER. The plug-in's own is 1.2 dB
  down at 15 kHz and 2.8 dB at 18 kHz going from 96 to 48 kHz, so it is worth
  comparing by ear on cymbals.
- **Handing results over to sounding voices.** A voice playing while its
  result is remade can still click. Curing it needs a second copy of the
  results. There is room: a JSFX can ask for more than 8 million words with
  `options:maxmem` (REAPER 5.10), which 0005 didn't know.
- **Normalising on Print.** It would make what is printed differ from what
  was heard.

## Consequences

- A result can differ from the one 1.3 made from the same settings: quieter
  where the attack was turned up too far, unshifted where the shift had no
  reason, shorter where there was silence.
- The numbers 0.25, 0.001 and 60 dB were chosen on made-up sounds.

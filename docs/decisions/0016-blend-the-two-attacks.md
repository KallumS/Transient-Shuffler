# 0016 - Attack blend mixes the borrowed attack with the body's own

- **Date:** 2026-12-29
- **Status:** Accepted; [0018](0018-offset-and-flip-by-ear.md) adds a way to line the two hits up by hand

## Context

The swap was all or nothing. An 808 given a kick's click lost its own attack
entirely. An outside review suggested a control between the two, and the user
asked for it.

## Decision

**Attack blend**, 0 to 100%:

- **100% (the default)** is all borrowed: exactly the result before there was
  a blend, so saved projects sound the same.
- **0%** is the body sample as it was, start to end.
- **In between**, the two are mixed with the crossfade's own rule (0003):
  sine and cosine, evened out by how alike the two are over the attack. So the
  level holds, and a sound blended with itself is unchanged.
- **The mix is what is crossfaded into the body.** How alike the mix and the
  body are is worked out from how much of the body is in it.
- **Match level and Attack trim** act on the borrowed part only, and don't
  depend on the blend.
- **The body's own attack moves with its body** when Align phase shifts it, or
  there would be a jump at the splice.

## Consequences

- At halfway the borrowed part is at 71%, not 50%, for sounds that aren't
  alike. That is what keeps the loudness steady.
- Two peaks that land together can add up to 3 dB more than either. The peak
  beside *Result* shows it.
- Align phase lines the two up at the splice, not at the hit, so the two hits
  can be up to 2.5 ms apart in a blend. If it sounds hollow or doubled, try
  Align phase off.
- With less than 100%, the result starts up to 5 ms before the hit even if the
  attack sample has nothing there, so the body's own rise isn't cut.

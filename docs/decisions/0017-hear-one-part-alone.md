# 0017 - Attack and Body play one part of the result alone

- **Date:** 2026-12-29
- **Status:** Accepted

## Context

To choose a splice it helps to hear what is borrowed, and what is left, by
themselves. That could be:

- switches that mute one part of everything played, MIDI and Print included;
- buttons that play one part, once.

## Decision

Two buttons under Play and Print, **Attack** and **Body**.

- **The parts add up to the result.** Attack is the result up to the splice,
  and the crossfade less the body in it. Body is the rest. So Attack is the
  attack as it is used: matched, trimmed and blended, not the raw sample.
- **Body starts at the splice**, not after a silence as long as the attack.
- **A part plays by itself.** What is sounding stops first, or the tail of one
  would hide the other. Play after a part stops the part.
- **MIDI and Print are always the whole result**, so nothing can be printed
  with half of it left muted by mistake.
- **The parts are worked out as they play** (`part_sample`, from `s_rx`), so
  they need no memory of their own.

## Consequences

- The Result row is at least 172 px tall, 40 more than before. It fits at the
  size the window opens; the rows for A and B give up the room.
- With a very short crossfade, Body can start with a click. In the result the
  attack is there to meet it.

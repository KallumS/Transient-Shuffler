# 0018 - Offset and Flip work from where Align phase left it

- **Date:** 2026-12-29
- **Status:** Accepted

## Context

Align phase picks the shift and polarity that match best by its own measure,
at the splice. The ear may prefer another, above all in a blend, where the two
hits matter as much as the splice. The controls could be:

- settings that replace what Align phase found;
- adjustments made on top of it.

## Decision

- **Offset**, -10 to +10 ms in hundredths, is added to Align phase's shift. +
  is the attack later, - is the attack earlier.
- **Flip** turns the borrowed attack over from however Align phase left it, so
  pressing it always changes something. The body is never turned over.
- **With Align phase off** they are the whole shift and the whole polarity.
- **Snapping, the crossfade's shape and Match level come after**, from where
  the two really are.
- In a blend the body's own attack stays with its body, so Offset moves the two
  hits apart or together. The result starts early enough to keep all of it.
- They share a cell, so the window doesn't grow.

## Consequences

- Dropping another sample, or moving the splice, can change what Align phase
  finds, and so what the same Offset and Flip give. For a fixed setting, turn
  Align phase off.
- A large negative Offset with a short attack can let the body's own hit be
  heard after the borrowed one.
- Nothing makes up for the two cancelling at the splice if they are set so that
  they do. That is what the ear is for.

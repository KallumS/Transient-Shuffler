# Transient Shuffler

A REAPER plug-in (JSFX) that gives one sample the attack of another. Drop two
samples on it. The result keeps **A's body** (its sustain and tail) and takes
**B's attack**, or the other way round.

![The window with an 808 as A and a punchy kick as B](docs/window.png)

## Install

**With ReaPack** (easiest, and it keeps it up to date): Extensions ->
ReaPack -> Import repositories, paste
`https://raw.githubusercontent.com/KallumS/Transient-Shuffler/main/index.xml`,
then Browse packages, find Transient Shuffler and Install. That link only works
once this has been merged into the main branch.

**By hand:**

1. Copy `TransientShuffler.jsfx` into REAPER's `Effects` folder (*Options →
   Show REAPER resource path*, then open `Effects`).
2. On a track, add the FX **JS: Transient Shuffler**.

Needs REAPER 6.05 or later.

## Use

- **Drop samples.** Drop a file on row A or row B, or drop two files at once
  to fill both. REAPER reads WAV, AIFF, FLAC, MP3 and OGG. Each sample can be
  up to 16 seconds long at 48 kHz.
- **Choose the result.** *A with B's attack* or *B with A's attack*.
- **Listen.** Click any waveform, use the Play buttons, or play MIDI notes
  into the track. Velocity sets the level. While a sound plays, its Play
  button becomes Stop.
- **Set the splice.** *Find attack* (on to start with) measures where the
  attack sample's attack ends and splices there. Attack length then shows
  what it found, and a mark under each sample shows where its own attack
  ends. To choose the splice yourself, drag the line in the waveforms or
  move *Attack length*, which turns Find attack off. All three rows share
  one time axis, lined up on each sample's hit, so you can see which part of
  each sample is used. Parts that are used are drawn light and parts that
  aren't are drawn dark.
- **Snap to zero crossings.** Turn this on to move the splice up to 5 ms, to
  where both sounds cross zero together, so the join can't click. Attack
  length then shows where it moved to, for example "31.3 → 29.9 ms".
- **Print.** Adds the result to the project as a new item.
- **Undo.** If you replace or clear a sample by mistake, the message at the
  top offers Undo. Messages stay until you dismiss them.

Samples are remembered by their file path and load again when you reopen the
project.

| Control | What it does |
| --- | --- |
| Attack length | How much of the start comes from the attack sample. It shows ", found" when Find attack set it. |
| Crossfade | How long the attack takes to blend into the body. |
| Attack trim | Turns the borrowed attack up or down. |
| Output | The level of what plays. It doesn't change what gets printed. |
| Hit threshold | How close to its peak a sample must get before its hit counts as started. |
| Find attack | Measures where the attack sample's attack ends, and splices there. If it can't find an end (a slow swell, for example), Attack length is used. |
| Snap to zero crossings | Moves the splice up to 5 ms, to where both sounds cross zero together. |
| Match level | Scales the borrowed attack so its peak matches the attack it replaces. |
| Align phase | Shifts the body by up to 2.5 ms, and flips it if that matches better, so the splice adds up instead of cancelling. |
| View | *Attack* zooms in on the splice. *Whole* shows everything. Scroll over the waveforms to zoom. |
| Options | Pass input audio through, choose what MIDI notes play, set the interface size (100–200%), clear a sample. |

Everything except loading a sample works from the keyboard when the window
has focus:

- Tab and Shift+Tab move between controls.
- Return or Space presses the focused control.
- The arrow keys move a slider, and Shift makes the steps finer.
- With nothing focused, Space plays or stops the result.
- Esc stops playback.
- 1 and 2 choose the result.
- A and B play the samples.

## How the swap works

1. Each sample's hit is found: the first moment it gets within the hit
   threshold of its peak. The two hits are lined up.
2. Up to the attack length, the result is the attack sample, starting 5 ms
   before the hit so the rise isn't cut. With *Find attack* on, the attack
   length is where that sample's attack ends. That is the earlier of two
   moments:
   - its level stops falling fast and settles into the body;
   - its sound above 2.5 kHz (the click or pick) fades 20 dB.
3. From the attack length the two samples crossfade, so all of the attack is
   kept. The shape of the crossfade depends on how similar the two are at
   that point, so the level stays even whether they are alike or not. With
   *Snap to zero crossings* on, the crossfade starts where both sounds cross
   zero.
4. After the crossfade, the result is the body sample, unchanged.

## Design

- **Colours.** The house scheme, from Miderator's `Theme.h`: a dark cool-grey
  background, light grey controls with dark text, one yellow for whatever is
  on, chosen or sounding, and red only for errors. Text meets Apple's
  contrast targets.
- **Apple's Human Interface Guidelines.** Checked against all 19 Foundations
  pages. See [docs/apple-hig-review.md](docs/apple-hig-review.md) for what
  changed, what was already met, and what a JSFX can't do.
- **Options → Theme**: the window in any of Kalibre's twenty-one colour
  themes: Midnight Yellow (as it always was), Violet Lime, Crimson Night,
  Obsidian, Porcelain, Cobalt Flare, Emerald Glow, Ember Gold, Frostbite,
  Copper Tide, Plum Gold, Pebble Lemon, Graphite Tangerine, Gunmetal Blue,
  Slate Mint, Ink Azure, Chalk Apricot, Concrete Green, Steel Turquoise, Linen
  Meadow and Silver Lagoon. Porcelain, Pebble Lemon, Chalk Apricot, Concrete
  Green, Linen Meadow and Silver Lagoon are the light ones.
- What a click changes in the window passes from how it was to how it is,
  instead of jumping. **Fades** in the same menu turns them off.

## Tests

The plug-in's own code runs outside REAPER in WDL's EEL2 interpreter, with
REAPER's calls replaced by stand-ins:

```sh
# build the interpreter once, from https://github.com/justinfrankel/WDL
cd WDL/eel2 && make NO_GFX=1 MAXLOOP=1048576 loose_eel
python3 tests/run_tests.py path/to/loose_eel        # 797 checks
python3 tests/render_preview.py path/to/loose_eel out/   # pictures of the window
```

The tests check that:

- each hit is found, and where each attack ends (a kick's click, a pluck's
  pick, a snare's crack; nothing for a slow swell);
- snapping moves the splice to where both sounds are nearer zero;
- the attack, the crossfade and the body all come out exactly right;
- a sample given its own attack comes back unchanged, even flipped upside
  down;
- the level holds through the crossfade;
- loading converts the sample rate, filters out content above the new
  Nyquist, and folds surround down to stereo;
- playback, printing and saving with the project work;
- the window's dragging, clicking, zooming, keyboard control, Undo and
  interface sizes work.

Two things only REAPER can confirm: how files are read, and where *Print*
puts the new item. Print should put it on this track.

## For whoever works on it next

[`CLAUDE.md`](CLAUDE.md) is the working guide; [`docs/decisions/`](docs/decisions/README.md) holds the reasons behind it, and [`docs/sessions/`](docs/sessions/README.md) a log of each working session.

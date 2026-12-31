# Transient Shuffler

A REAPER plug-in (JSFX) that gives one sample the attack of another. Drop two
samples on it. The result keeps **A's body** (its sustain and tail) and takes
**B's attack**, or the other way round.

![The window with an 808 as A and a punchy kick as B](docs/window.png)

**In Ableton Live:** `ableton/` has Transient Shuffler as a Max for Live instrument. See [`ableton/README.md`](ableton/README.md).

![Transient Shuffler in Ableton Live](ableton/window.png)

## Install

**With ReaPack** (easiest, and it keeps it up to date): Extensions ->
ReaPack -> Import repositories, paste
`https://raw.githubusercontent.com/KallumS/Transient-Shuffler/main/index.xml`,
then Browse packages, find Transient Shuffler and Install.

**By hand:**

1. Copy `TransientShuffler.jsfx` into REAPER's `Effects` folder (*Options →
   Show REAPER resource path*, then open `Effects`).
2. On a track, add the FX **JS: Transient Shuffler**.

Needs REAPER 6.17 or later.

## Use

- **Drop samples.** Drop a file on row A or row B, or drop two files at once
  to fill both. REAPER reads WAV, AIFF, FLAC, MP3 and OGG. Each sample can be
  up to 16 seconds long in a 48 kHz project (8 seconds at 96 kHz), whatever
  rate the file itself is at. A longer one is cut there, and marked "(cut)".
- **Choose the result.** *A with B's attack* or *B with A's attack*.
- **Listen.** Click any waveform, use the Play buttons, or play MIDI notes
  into the track. Velocity sets the level. While a sound plays, its Play
  button becomes Stop.
- **Hear one part.** Under the result, *Attack* plays only its attack, as it
  is used, and *Body* plays only the rest, from the splice. MIDI notes and
  Print always use the whole result.
- **Set the splice.** *Find attack* (on to start with) measures where the
  attack sample's attack ends and splices there. Attack length then shows
  what it found, and a mark under each sample shows where its own attack
  ends. To choose the splice yourself, drag the line in the waveforms or
  move *Attack length*, which turns Find attack off. All three rows share
  one time axis, lined up on each sample's hit, so you can see which part of
  each sample is used. Parts that are used are drawn light and parts that
  aren't are drawn dark.
- **Blend the attacks.** Lower *Attack blend* to keep some of the sample's own
  attack under the borrowed one: an 808 with just enough of a kick's click to
  cut through, for example. If a blend sounds hollow or doubled, move
  *Offset* a little, or try *Flip*.
- **Line them up by ear.** *Offset* moves the attack later or earlier, and
  *Flip* turns it upside down, both from wherever Align phase put it. Hold
  Shift with the arrow keys for the finest steps, and double-click *Offset* to
  put it back to 0.
- **Snap to zero crossings.** Turn this on to move the splice up to 5 ms, to
  where both sounds are nearest zero, so the join is less likely to click. Attack
  length then shows where it moved to, for example "31.3 → 29.9 ms".
- **Watch the peak.** The result's loudest point is shown beside its name. It
  turns red above 0 dB, where it may clip.
- **Print.** Adds the result to the project as a new item.
- **Undo.** If you replace or clear a sample by mistake, the message at the
  top offers Undo. Messages stay until you dismiss them.

Samples are remembered by their file path and load again when you reopen the
project.

| Control | What it does |
| --- | --- |
| Attack length | How much of the start comes from the attack sample. It shows ", found" when Find attack set it, and "30.0 → 7.5 ms" when it was moved: by snapping, or to fit an attack sample shorter than that. |
| Crossfade | How long the attack takes to blend into the body. |
| Attack trim | Turns the borrowed attack up or down. |
| Attack blend | How much of the attack is borrowed. 100% is all borrowed; lower keeps more of the sample's own attack; 0% is the sample as it was. |
| Output | The level of what plays. It doesn't change what gets printed. |
| Hit threshold | How close to its peak a sample must get before its hit counts as started. |
| Find attack | Measures where the attack sample's attack ends, and splices there. If it can't find an end (a slow swell, for example), Attack length is used. |
| Snap to zero crossings | Moves the splice up to 5 ms, to where both sounds are nearest zero. |
| Match level | Scales the borrowed attack so its peak matches the attack it replaces, turning it up by 24 dB at most. |
| Align phase | Shifts the body by up to 2.5 ms, and flips it if that matches better, so the splice adds up instead of cancelling. The body stays put where shifting it wouldn't help. |
| Offset | Moves the attack up to 10 ms later (+) or earlier (-) against the body, on top of what Align phase did. |
| Flip | Turns the attack upside down from however Align phase left it. Keep whichever sounds fuller. |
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

## If something is wrong

- **"Couldn't read" a sample.** The file has been moved, renamed or deleted,
  or the project was opened on another computer. Drop the file on its row
  again. Only the file's path is saved, not its sound, so keep the samples
  with the project.
- **It clips or sounds too loud.** Look at the peak beside *Result*. Turn
  *Attack trim* down, or turn *Match level* on. *Output* only changes what
  you hear, not what is printed.
- **A sample is shorter than its file.** "(cut)" beside its length means it
  was too long to hold. Trim the file first.
- **The attack is shorter than I set.** The attack sample itself is shorter
  than that, so the splice was moved to fit.
- **The splice is in the wrong place.** Move *Attack length*, or change *Hit
  threshold* if the marks at the top of the rows aren't on the hits.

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
   *Snap to zero crossings* on, the crossfade starts where both sounds are
   nearest zero. If the attack sample ends sooner than that, the splice and
   the crossfade are shortened to fit inside it.
   With *Attack blend* below 100%, the body sample's own attack is mixed in
   too, at a level that stays even.
4. After the crossfade, the result is the body sample, unchanged.

## Design

- **Colours.** The house scheme, from Miderator's `Theme.h`: a dark cool-grey
  background, light grey controls with dark text, one yellow for whatever is
  on, chosen or sounding, and red only for errors. Text meets Apple's
  contrast targets.
- **Apple's Human Interface Guidelines.** Checked against all 19 Foundations
  pages. See [docs/apple-hig-review.md](docs/apple-hig-review.md) for what
  changed, what was already met, and what a JSFX can't do.
- **Options → Theme**: the window in any of Kalibre's twenty colour themes:
  Midnight Yellow (as it always was), Violet Lime, Crimson Night, Obsidian,
  Silver Lagoon, Cobalt Flare, Emerald Glow, Ember Gold, Frostbite, Copper
  Tide, Plum Gold, Pebble Lemon, Graphite Tangerine, Gunmetal Blue, Slate
  Mint, Ink Azure, Chalk Apricot, Concrete Green, Steel Turquoise and Linen
  Meadow. Silver Lagoon, Pebble Lemon, Chalk Apricot, Concrete Green and Linen
  Meadow are the light ones.
- What a click changes in the window passes from how it was to how it is,
  instead of jumping. **Fades** in the same menu turns them off.

## Tests

The plug-in's own code runs outside REAPER in WDL's EEL2 interpreter, with
REAPER's calls replaced by stand-ins:

```sh
# build the interpreter once, from https://github.com/justinfrankel/WDL
cd WDL/eel2 && make NO_GFX=1 MAXLOOP=1048576 loose_eel
python3 tests/run_tests.py path/to/loose_eel        # 1143 checks
python3 tests/render_preview.py path/to/loose_eel out/   # pictures of the window
```

The tests check that:

- each hit is found, and where each attack ends (a kick's click, a pluck's
  pick, a snare's crack; nothing for a slow swell);
- snapping moves the splice to where both sounds are nearer zero;
- the attack, the crossfade and the body all come out exactly right;
- a sample given its own attack comes back unchanged, even flipped upside
  down;
- the level holds through the crossfade, and a peak inside it isn't turned up
  too far;
- wide stereo sounds line up, and unrelated ones aren't shifted;
- a very short attack sample leaves no silence;
- Attack blend gives the borrowed attack at 100%, the untouched sample at 0%,
  and a steady level between;
- loading converts the sample rate, filters out content above the new
  Nyquist, and folds surround down to stereo;
- Offset and Flip do exactly what they say, on top of Align phase, and never
  cut or flip the body;
- *Attack* and *Body* add up to exactly the result;
- playback, printing and saving with the project work;
- the window's dragging, clicking, zooming, keyboard control, Undo and
  interface sizes work.

Some things only REAPER can confirm, among them how files are read, where
*Print* puts the new item (it should be this track), and whether the keyboard
reaches the window. [`CLAUDE.md`](CLAUDE.md) has the full list.

## For whoever works on it next

[`CLAUDE.md`](CLAUDE.md) is the working guide; [`docs/decisions/`](docs/decisions/README.md) holds the reasons behind it, and [`docs/sessions/`](docs/sessions/README.md) a log of each working session.

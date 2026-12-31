# Transient Shuffler

A REAPER plug-in (JSFX) that gives one sample the attack of another: drop two
samples on its window and the result keeps A's body (its sustain and tail)
and takes B's attack, or the other way round. Heard from the window or with
MIDI, kept with **Print** (a new item in the project).

The user is not a developer. Explain in plain words, show pictures of what
changed (`tests/render_preview.py`), and keep the README's "Use" section true:
it is how they learn the plug-in.

## Where the reasons are

- **[`docs/decisions/`](docs/decisions/README.md)** - one record per choice
  someone could reasonably make the other way. Referred to by number:
  **(0003)** is `docs/decisions/0003-a-crossfade-that-holds-its-level.md`.
  Not edited to stay true: a reversed decision keeps its text and gains a
  pointer to the one that replaced it.
- **[`docs/sessions/`](docs/sessions/README.md)** - one log per working
  session: the route, the mistakes, what looked broken and was not, what is
  still missing.
- **[`docs/apple-hig-review.md`](docs/apple-hig-review.md)** - the plug-in
  checked against all 19 pages of Apple's HIG Foundations (0010).

Write to these when something changes. A rule here without its reason gets
undone.

## Shape of it

Everything is one file, `TransientShuffler.jsfx`, in sections:

| Section | What it does |
| --- | --- |
| `@init` | The memory map, the house colours, and every function: loading (`load_into`, `load_slot`, `replace_slot`, `undo_change`), analysis (`find_onset`, `find_attack_end`, `make_hybrid`, `recompute`), `housekeeping`, voices, `print_result`, and the drawing and controls (`ui_button`, `ui_toggle`, `ui_slider`, `draw_wave`...). |
| `@slider` | A change to a parameter that shapes the results marks them for recomputing (`shape_changed`). |
| `@block` | MIDI note-ons start voices; Play/Stop from the window arrive here as counters; loading and recomputing happen here while the window is closed (0007). |
| `@sample` | Eight voices, summed, plus the input if *Pass input audio through* is on. |
| `@serialize` | The two file paths, the view and the interface size. Never the audio (0005). |
| `@gfx` | The window: layout, dropped files, the bar (messages, Undo, Options), the controls, the three waveform rows, mouse and keys. |

| Sound | Index | Memory |
| --- | --- | --- |
| Sample A | 0 | `A_L`, `A_R` |
| Sample B | 1 | `B_L`, `B_R` |
| A with B's attack | 2 | `H1_L`, `H1_R` |
| B with A's attack | 3 | `H2_L`, `H2_R` |

Each sound is planar stereo of up to `MAXLEN` (800 000) frames; per-sound
facts are small tables indexed by that number (`s_len`, `s_on` the hit,
`s_pk`, `s_lag`, `s_pol`, `s_gain`...). `s_tend[0..1]` is where A's and B's
attacks end (0 if none was found, 0012). `s_att`, `s_xf` and `s_s0` hold each
result's own splice, crossfade and crossfade start, after finding, fitting
and snapping; `s_like` is how alike the two are there, and `s_cut` says a
file was too long to hold. `SCRATCH` (2 x `MAXLEN`) is shared by loading and printing. `ATK`
is `find_attack_end`'s own working space, `TAIL` `load_into`'s and `WIN`
`best_lag`'s. Everything ends below 8 388 608 words, a JSFX's
memory; a test checks it.

`tests/` runs the plug-in's own code outside REAPER (0008):
`run_tests.py` splits the file into its sections, swaps REAPER's calls for
stand-ins and drives it with `tests.eel`; `render_preview.py` draws the
window to PNGs.

## Working in it

```sh
# once: WDL's EEL2 interpreter (github.com/justinfrankel/WDL, WDL/eel2)
make NO_GFX=1 MAXLOOP=1048576 loose_eel
# every change: 1143 checks, at the real MAXLEN and a small one
python3 tests/run_tests.py path/to/loose_eel
# after any drawing change: look at it
python3 tests/render_preview.py path/to/loose_eel out/
```

- **Look at a render after any drawing change.** Text widths there are
  estimated (bytes x size), so a name cut short in the preview may fit in
  REAPER; everything else is the plug-in's own layout.
- **When fixing a bug, have a test fail on the old code first.**
- **GitHub runs the tests** on every pull request and on `main`
  (`.github/workflows/check.yml`).
- **Commit and push early.** The container can restart mid-session.
- reaper.fm is blocked by this environment's network policy. Check JSFX
  calls against real code instead: Saike's (github.com/JoepVanlier/JSFX) and
  ReaTeam's (github.com/ReaTeam/JSFX) collections, cloned to the scratchpad,
  and WDL's `eel_lice.h` / `eel_strings.h` for gfx and string functions.
- Nothing can be tried in REAPER from here. Say so whenever a change rests on
  a REAPER behaviour the tests stub out.

## Rules that are easy to break

- **EEL2 is not C.**
  - `||` and `&&` have equal precedence, and so do `|`, `&` and `~`: bracket
    every mix.
  - `~` is XOR. There is no bitwise NOT.
  - `?:` binds tighter than `=`: write `c ? (x = 1) : (y = 2)`.
  - Variable names ignore case: `aL` and `al` are the same variable.
  - A loop stops after about a million passes, without saying so. `MAXLEN`
    stays under that.
- **Functions go in `@init`.** The test harness wraps every other section in
  a function, and EEL can't nest them.
- **A REAPER call that hands values back through its arguments**
  (`file_riff`, `midirecv`, `gfx_measurestr`) is rewritten by `adapt()` in
  `run_tests.py` and `render_preview.py`. Change that call, change those.
  Every other REAPER call needs a stand-in in `STUBS`, with the same number
  of arguments.
- **Heavy work stays off the audio thread** (0007). Loading and recomputing
  run from `@gfx`, and only fall back to `@block` while the window is closed.
- **A parameter changed from the window** is set, then
  `slider_automate(mask)` is called, then `dirty = 1` if it changes the
  sound. The masks are:
  - 1 Attack length;
  - 2 Crossfade;
  - 4 Attack trim;
  - 8 Match level;
  - 16 Align phase;
  - 32 Hit threshold;
  - 64 Result;
  - 128 MIDI notes play;
  - 256 Output;
  - 512 Pass input through;
  - 1024 Find attack;
  - 2048 Snap to zero crossings;
  - 16384 Attack blend;
  - 32768 Offset;
  - 65536 Flip.

  The variable is still called `onset_db`, though the control is now
  *Hit threshold*.
- **Choosing the splice by hand turns Find attack off** (0012). Moving
  Attack length, by slider, keys or dragging the line, does it. Anything new
  that sets the splice should do the same.
- **The splice belongs to each result** (0012, 0013). `att_s`, `xf_s` and
  `s0_s` are the Attack length and Crossfade settings in samples.
  `make_hybrid` starts from them and writes what it really used to `s_att`,
  `s_xf` and `s_s0`, which `@gfx` copies back into those globals for
  drawing. Tests check a result against `s_s0[d]` and `s_xf[d]`, never the
  globals.
- **A new parameter that shapes the results** goes in `shape_changed()` and
  among the `u_...` copies in `recompute()`, or automating it does nothing.
- **The order in `make_hybrid` matters** (0015): fit inside the attack
  sample, line up, then Offset and Flip (0018), snap, measure likeness again, then the gain.
- **The crossfade's formula is in two places**: `make_hybrid`, and
  `part_sample`, which plays the attack or the body alone (0017). Change both;
  a test checks that the parts add up to the result.
- **The crossfade starts at the attack length** (0012); it isn't centred on
  it.
- **Replacing or clearing a sample goes through `begin_change()` and
  `replace_slot()`.** That way Undo can put the old sample back. Never
  `strcpy` into `#pathA` / `#pathB` directly, except in `undo_change`.
- **Messages stay until dismissed** (0010). Don't put a timer on `#status`.
- **Every new control:**
  - registers for Tab (`focusable`);
  - can be pressed or moved from the keyboard;
  - draws a focus ring;
  - gives a hint that starts with its own name;
  - is at least 28 px tall (20 px is the least), with 12 px between it and
    the next one.

  `ui_button`, `ui_toggle` and `ui_slider` already do all of this.
- **Every gesture has a control that does the same thing.** Dragging the
  splice is *Attack length*; clicking a waveform is the Play buttons;
  scrolling is *View*. Dropping a file has none, because JSFX has no file
  dialog.
- **Nothing that matters at the bottom of the window** (Apple: people drag
  windows off the bottom of the screen). The controls go at the top.
- **Never commit Apple's guideline pages** (0011). The repository is public
  and they are Apple's copyrighted text.

## Colour

The house scheme, taken from Miderator's `Theme.h` (0009):

- a dark cool-grey background (`GROUND #23272E`);
- light grey controls (`CONTROL #A9AFBA`) with dark text on every button
  (`INK #14171C`);
- one yellow (`ACCENT #FFF200`), only for what is on, chosen or sounding,
  never for hover or dragging;
- every grey blue-shifted (R < G < B).

Text uses `TEXT`, `LABEL2` (7.3:1) or `WARN_TEXT` (7.5:1) for errors. The
house red `WARN #D2483F` is only 3.4:1, so it marks things but is never used
for text. The window is always dark.

## Where it stands

Version 1.0 was built on 2026-10-15, reviewed against Apple's HIG and
merged into `main` (pull request #1).

On 2026-10-25, *Find attack* (0012) and *Snap to zero crossings* (0013)
were added, and the crossfade now starts at the attack length. All of it is
on `main` and in the ReaPack index. 1.1 (2026-12-22) has Kalibre's themes and
fades (0014), and 1.3 (2026-12-28) its twenty themes. 1.4 (2026-12-29) fixes what an outside review
found (0015) and adds *Attack blend* (0016) and the *Attack* and
*Body* buttons (0017), and *Offset* and *Flip* (0018); `index.xml` gets it once it is on `main`.

**It hasn't been tried in REAPER yet.** These depend on REAPER behaviour the
tests stub out:

- what `export_buffer_to_project`'s track argument of `-1` does;
- whether `file_riff` reads files other than WAV;
- whether `gfx_getfont(#str)` works and `.AppleSystemUIFont` resolves on
  macOS;
- whether REAPER passes Tab and the arrow keys to the window;
- whether `file_open` works from `@block`;
- how well Find attack does on real samples, as opposed to the made-up ones
  in the tests.

The latest session log's "Not done yet" lists the rest.

## The Ableton device (branch `ableton`)

`ableton/` is Transient Shuffler as a Max for Live instrument, for Live 12.1 or later (it runs on Max 9's JavaScript, in a `[v8ui]`). It is on this branch only: `ableton` is `main` with the device added, so REAPER work goes on `main` and is merged in (`git merge main`). `ableton/README.md` is the musician's guide to it.

- **Build**: `python3 ableton/kit/build.py ableton/device.json` writes the `.amxd`, the `.maxpat` and the bundle `TransientShuffler.js`; with `--check` it fails if they are stale. Rebuild after any change to the code it carries, the kit or `device.json`, and commit what it writes: the user copies those files straight into Live.
- **Test**: `node --test ableton/tests/test_device.js`, on a pretend Max and a pretend Live set (`ableton/kit/test/max.js`).
- **Picture**: `node ableton/window.js` redraws `ableton/window.png` (two sounds swapping attacks), the picture in both READMEs, from the device's own drawing code on that pretend Max; it needs Playwright's Chromium. Redraw it after any change to what the device shows, and look at it.
- **The kit is shared.** `ableton/kit/` is the same in all eighteen family repositories with a device: change it in one, copy it to all, rebuild and test each. `ableton/kit/runtime/` is Middaw's `runtime/`, copied unchanged - fix Middaw, then copy. `ableton/kit/VENDORED.md` has the commits.
- **Not yet opened in Live.** Everything is tested against stand-ins for Max and the Live Object Model; say so rather than claim it works in Live.
- **The sound is `TransientShuffler.jsfx`'s DSP translated to gen~** by `ableton/kit/jsfx2gen.js` at build time; the window is the JSFX's own, on Middaw's runtime, sending every slider to gen~. The tests read the gen~ code back out of the built device and run it as JavaScript beside the runtime, sample for sample. **gen~ itself has not compiled it yet**: the first time it opens in Max is the first real test.
- The EEL2 traps above bind the translator too, and one more: gen~'s memory is fixed when the device is built (`memory` in `device.json`), and a test fails if what the plug-in can reach is ever larger. A change to the DSP that grows a buffer may need it raised.
- The window's copy of the plug-in hears no audio, so anything it draws from the sound (a meter, a scope) stays still.
- **What the window tells `@block`** goes to gen~ by name: `fromWindow` and `from_window` in `device.json`, both, with `ui_trig` after what it is to play. A new one missing there does nothing in Live and no error is shown.
- `ableton/look.js` sets `kt_host`, so the window has no themes or fades of its own in Live (0019).
- `ableton/actions.js` reads the two sounds dropped on the device strip into the plug-in and copies its memory to the buffer~ gen~ plays from. Print has no equivalent in Live.
- **The colours are Live's**: `ableton/kit/palette.js`, after Ableton Live 8's default theme (Starting Blocks' experiment of 18 September 2026, commit 2765b0a3): neutral greys, an amber accent, every word 7:1, ink on every button. `Palette.tone` translates the script's colours as the window draws: the house scheme's one for one, its yellow to the amber, any other grey made neutral at the same brightness, other colours left alone. So nothing in the script changes for Live, and a new house colour in it needs a line in `HOUSE`. `kit/test/palette_suite.js` (run by `tests/test_device.js`) holds the contrast. The REAPER version keeps the house scheme.

## Themes and fades

The window is drawn in one of twenty themes, chosen in Options → Theme (0014),
and what a click changes fades. The `kt_…` functions hold both. Colours stay
written in the house scheme and are turned as they're set, so **every new
`gfx_set` or `gfx_r = …` goes through the function that ends with
`kt_turn()`**. `kt_begin()` starts a frame and `kt_end()` ends it; images 126
and 127 are theirs. New sliders go after Theme and Fades. `kt_host` set by the
host (Kalibre) means it does both itself. The code is the same in the whole
family: change it everywhere or nowhere.

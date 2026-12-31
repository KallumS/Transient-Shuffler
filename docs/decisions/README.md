# Decisions

One file per decision that would otherwise have to be argued again from
scratch: what the situation was, what was chosen, and what it costs. They are
dated and numbered, and **they are not edited to stay true**. A reversed
decision keeps its text and gains a line at the top pointing at the one that
replaced it.

`CLAUDE.md` is the working guide; these are the reasons underneath it.

| | | |
| --- | --- | --- |
| [0001](0001-a-jsfx.md) | A JSFX, not a ReaScript or a compiled plug-in | Accepted |
| [0002](0002-line-up-the-hits-and-swap-whole-sections.md) | Line up the hits and swap whole sections of sound | Accepted; crossfade placement replaced by 0012 |
| [0003](0003-a-crossfade-that-holds-its-level.md) | A crossfade that holds its level, and lines the two up first | Accepted; amended by 0015 |
| [0004](0004-match-the-attack-it-replaces.md) | Match level means the attack it replaces | Accepted; amended by 0015 |
| [0005](0005-samples-in-memory-at-the-projects-rate.md) | Samples are held in memory at the project's rate; only their paths are saved | Accepted; amended by 0015 |
| [0006](0006-hear-it-in-the-window-keep-it-with-print.md) | Hear it from the window or MIDI; keep it with Print | Accepted |
| [0007](0007-heavy-work-off-the-audio-thread.md) | Loading and recomputing happen in the window, not the audio thread | Accepted |
| [0008](0008-test-the-plug-ins-own-code-outside-reaper.md) | Test the plug-in's own code outside REAPER, and look at pictures of it | Accepted |
| [0009](0009-the-house-colours-always-dark.md) | The house colours, always dark | Accepted; added to by 0010 |
| [0010](0010-apples-hig-foundations.md) | Apple's HIG Foundations are the standard for the window | Accepted |
| [0011](0011-apples-pages-stay-out-of-the-repository.md) | Apple's guideline pages stay out of the repository | Accepted |
| [0012](0012-find-where-the-attack-ends.md) | Find where each attack ends, and keep all of it | Accepted |
| [0013](0013-snap-to-zero-crossings.md) | Snap to zero crossings, both sounds at once | Accepted; amended by 0015 |
| [0014](0014-the-window-in-eleven-themes.md) | The window in eleven themes, what changes fades, and no bar under a chosen button | Accepted |
| [0015](0015-the-splice-as-it-is-heard.md) | Level, phase and length are judged on what is heard at the splice | Accepted |
| [0016](0016-blend-the-two-attacks.md) | Attack blend mixes the borrowed attack with the body's own | Accepted |
| [0017](0017-hear-one-part-alone.md) | Attack and Body play one part of the result alone | Accepted |
| [0018](0018-offset-and-flip-by-ear.md) | Offset and Flip work from where Align phase left it | Accepted |
| [0019](0019-an-ableton-device-the-splicing-in-the-window-the-playing-in-gen.md) | An Ableton device: the splicing in the window, the playing in gen~ (branch `ableton` only) | Accepted |

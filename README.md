# Woodshed

Editing practice in your own Vim. The shed teaches one lesson at a time in
rounds of ten goals, counts the keys you use against par, and brings lessons
back for review when they are due. Practice happens in scratch buffers with your own
mappings.

Woodshed needs Vim 9.1.0597 or later, on macOS or Linux. Install it with:

```sh
curl -fsSL https://raw.githubusercontent.com/mascah/woodshed/main/install.sh | sh
shed
```

The script installs the latest `shed` in `~/.local/bin`, or in the folder
`WOODSHED_INSTALL_DIR` names. It checks the download against the release's
checksums, and installs nothing if they differ. Run it again to upgrade; your
progress is kept. To install a given version, name its tag: `sh -s -- v0.1.0`
in place of `sh`. With Go, `go install github.com/mascah/woodshed@latest`
installs it as `woodshed`. `shed version` says which version you have.

`shed` opens the dashboard in your terminal. Each round runs in your own `vim`,
with your config, and you are back at the dashboard when it ends. The lessons
and the shed's Vim files are built into `shed`, which writes them to
`~/.local/share/woodshed`, under `XDG_DATA_HOME` when that is set, for Vim to
read, and again after an upgrade. A build that sits next to `lessons/`, as in
a checkout, reads those instead; set `WOODSHED_ROOT` to use another folder.

Practice needs no Vim plugin. For `:ShedNote` in your everyday Vim, the shed's
only Vim command, install this repository as one: with vim-plug,
`Plug 'mascah/woodshed'`, or as a package,
`git clone https://github.com/mascah/woodshed ~/.vim/pack/woodshed/start/woodshed`.

## The dashboard

```
 WOODSHED  practice in your own Vim  1 in inbox · ~/.local/state/woodshed/inbox
╭─ Due today ──────╮╭─ Streak ─────────╮╭─ Solid ──────────╮╭─ This week ──────╮
│ 3 lessons        ││ 6 days           ││ 11 of 53         ││ 83% clean        │
│ █▁▆▃▃▃▃ 7 days   ││ ▁▁▅▅▅▅▁█▅▅▂▂▅▁   ││ ━━━━━━━━━━━  21% ││ ██▇██▅▆▇▇▇▆▇▅▇▇▆ │
╰──────────────────╯╰──────────────────╯╰──────────────────╯╰──────────────────╯
╭─ Practice ────────────────────╮╭─ Today's session ──────────────── 4 rounds ─╮
│ › ▶ Start today's session     ││                                             │
│   ▶ Mixed practice            ││  ▶ review verb + motion       ◐ shaky       │
│ ───────────────────────────── ││  · review t T                 ◐ shaky       │
│   Foundations          ●●●●   ││  · review c                   ◐ shaky       │
│   Entering Insert      ●●◐●   ││  · learn  dd cc D C           ○ new         │
│   Along the line       ●●●◐   ││                                             │
│   Operators            ◐●◐○○○ ││  A session reviews up to three due lessons, │
│   Through the file     ○○○○○  ││  oldest first, then teaches the next new    │
│   Search and jumps     ○○○○○○ ││  one. Eight clean goals of ten pass a       │
│   Text objects         ○○○○○○ ││  round.                                     │
│   Repeat               ○○○○   ││                                             │
│   Visual               ○○○○   ││                                             │
│   Registers and macros ○○○○○  ││                                             │
│   Ex                   ○○○○○  ││                                             │
│                               ││                                             │
│                               ││                                             │
╰───────────────────────────────╯╰─────────────────────────────────────────────╯
 j/k move • l lessons • enter open • m mixed • s stats • ? help • q quit
```

The curriculum is eleven sections of small lessons, listed in teaching order
in `lessons/outline.json`. Each lesson is **new** until you pass a learn round
on it, **shaky** while you are still learning it, and **solid** once you recall
it reliably, with when it is next due.

The practice pane on the left starts today's session or mixed practice, and
lists the sections with a symbol for each lesson. The pane on the right shows
what the cursor is on: the session's rounds, a note on mixed practice, or a
section's lessons with their boxes, when each is due, and the selected
lesson's keys. Above the panes are the lessons due today, your streak, how
many lessons are solid, and this week's clean rate. On a tall terminal a strip
below them shows your practice by day, the reviews coming up, and the lessons
in each box.

| Key | Action |
| --- | --- |
| `j` `k` | Move in the pane with the focus; `g` and `G` go to its first and last row. |
| `l`, or Enter on a section | Into the section's lessons. A lesson is reached through its section. |
| `h`, `esc` | Back to the practice pane. `esc` does not quit. |
| Enter | Start today's session or its next round, open a lesson's page, or start a section review. |
| `m` | Mixed practice. |
| `s` | Stats. |
| `?` | Every key. |
| `q` | Quit. On a page, stats, or mixed practice, `q` and `esc` go back. |

Enter on a lesson opens its page, which scrolls with `j`, `k`, Space, `b`,
`d`, `u`, `g`, and `G`; Enter there starts a learn round while the lesson is
new and a review round after that. `s` shows stats: your totals, the strip,
and a row for each lesson with its box, its recent rounds, the last one's
clean count, its seconds per goal over the last five, and when it is due.

Today's session is a review round for each of up to three due lessons, oldest
first, then a learn round on the next new lesson, which opens on its page.
After each round a line above the keys says whether it passed, its clean
count and time, and what it did to the lesson, and the session pane ticks it
off. Enter on the session row starts the next. Leaving a round early, by quitting Vim, ends the session.

Every section ends in a review: twenty goals drawn evenly from its lessons,
with the keys hidden. Take it whenever you like. Passing it places the
section's new lessons as already known, so you can skip what you know.
Not passing changes nothing.

Mixed practice draws goals across every lesson you have learned, leaning
toward due and shaky ones, with the keys hidden. In its dialog, Space on a
section limits the round to the sections you choose, and `h` and `l` set its
length: 10, 20, or 40 goals, or 2, 5, or 10 minutes. A timed round ends at
the limit, and goes round its goals again if you get through them first.
Mixed rounds move no lesson's box; stats show them on a row of their own.

## Practising

| Key | Command | Action |
| --- | --- | --- |
| `<LocalLeader>h` | `:ShedHint` | The solution keys, then a demo. Any hint makes the goal not clean. |
| `<LocalLeader>r` | `:ShedReset` | Restore the goal and starting cursor. |
| `<LocalLeader>s` | `:ShedSkip` | Move to the next goal, which is not clean. |
| `Enter` | `:ShedNext` | Leave a round's summary, back to the dashboard. During a round Enter is not mapped. |
| | `:ShedCheck` | Show where the attempt stands. |
| | `:ShedClose` | Leave the round, back to the dashboard. |

`<LocalLeader>` is `\` unless you have set `maplocalleader`.

There is no check key. The shed checks after every Normal-mode change, when you
leave Insert mode, and when the cursor moves, and opens the next goal as soon as
one is solved. Text that has to change is highlighted, and so is the target of a
goal that only moves the cursor, except where finding it is the exercise. Put
`let g:woodshed_highlight = 0` in your vimrc to turn the highlight off.

A goal is **clean** when you solve it without a hint in at most two keys more
than par, the length of the shed’s solution. Which keys you use does not
matter. While the next goal is up, the panel shows how the last one went, with
the par solution if it was not clean:

```
Last: 15 keys · par 11 · try c i " r a t c h e t <Esc>
```

A learn round keeps the lesson’s keys in the panel; a review round does not.
The first goal of a lesson’s first learn round is played for you before it
is handed over. After the tenth goal, the summary shows how many were clean,
the time taken, and each goal that was not clean, and points out an obvious
long way round, such as arrow keys or repeated `x`.

A round with eight clean goals passes. A passed learn round puts the lesson
in the first review box; one that does not pass leaves it new. A passed review
round moves it up a box, and one that does not pass sends it back to the first.
Review intervals are 1, 3, 7, 14, and 30 days. Leaving a round early keeps the
goals you did in the record and moves nothing.

The demo plays one key every 400 milliseconds. Set `g:woodshed_demo_delay` to
another number of milliseconds to change that.

## Your data

Everything stays on this machine. The shed records drill IDs, times, outcomes,
key counts, seconds, and each round's clean count in `${XDG_STATE_HOME:-$HOME/.local/state}/woodshed`,
never the keys you typed. Key capture covers only the practice buffer. Set
`WOODSHED_STATE_DIR` in your environment to choose another location; the
shell, its rounds, and `:ShedNote` all read it. The shell hands Vim each round
in `round.json` there. Progress
from v2 of the shed, graded by a key count that dropped keys, does not carry
over; its files are left in place.

## Custom drills

Save one JSON object per `.json` file in `~/.vim/woodshed/drills/`, or set
`WOODSHED_DRILL_DIR` to your own directory. A custom drill joins the rounds
of the lesson its `technique` names, after the generated goals, or stands as a
lesson of its own under Custom. A file Vim cannot load is left out of its
round; see `:messages` there.

```json
{
  "id": "raise-timeout",
  "ft": "python",
  "lines": ["TIMEOUT = 29", "RETRIES = 3"],
  "start": "TIMEOUT",
  "expected": ["TIMEOUT = 30", "RETRIES = 3"],
  "technique": "increment",
  "solution": "<C-A>",
  "goal": "Increase the timeout by one.",
  "keys": "Ctrl-A"
}
```

`id`, `lines`, and `goal` are required, with `expected` (the
buffer when solved), or `target` (text the cursor must reach, for a drill that
only moves). The rest are optional. `ft` sets the filetype; `start` is text the
cursor starts on; `technique` is the id of the lesson the drill joins;
`solution` is the keys in Vim notation, which gives the drill a par. A drill
without one is clean when solved without a hint. The shed shows and counts a
custom solution but never runs it, so custom drills have no demo. A file whose
`id` a built-in drill has since taken loads as `custom-` plus that id. `keys` is display text for the hint, and is
required when there is no `solution`. A `hint` or `why` from an older file is
ignored, and so is a `skill`.

To generate one, ask your model for “one Vim editing drill as JSON following
the example below. Pick a lesson from this list: (paste the lesson ids
from `lessons/outline.json`). Give the starting lines, an exact expected buffer,
the text the cursor starts on, and the shortest solution in Vim key notation. Use a unique
lowercase slug as the ID. Return only JSON.” You can paste a sample of the kind
of text you edit.

## Friction inbox

When an edit in your real work feels clumsy, select the lines or put the cursor
on one and run `:ShedNote` with an optional note, such as
`:'<,'>ShedNote took me ages to swap these`. The shed saves just those lines,
the filetype, and the note to `inbox/` in the state directory. It reads
nothing else from your buffers, and only when you run the command. The
dashboard shows how many notes are waiting and where.

To turn a note into a drill, give your model the note file with: “Here is some
text I found awkward to edit in Vim, with my note. Write one Vim editing drill
as JSON, in the format below, that practises the lesson that would have
made this edit easy. Keep the text close to mine.” followed by the example
from Custom drills above.

## Development

See [`CONTRIBUTING.md`](CONTRIBUTING.md): `just check` runs every check, and
pull request titles are Conventional Commits, from which releases are cut.

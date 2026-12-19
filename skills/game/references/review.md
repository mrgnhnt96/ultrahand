# Reviewing a game screen

For the reviewer, when the design is a game's own screen: its display during play, its touch
controls, its title, setup, pause, settings or end screen. Read
[principles.md](principles.md) first and cite its keys as `game:<KEY>`. An app-like screen
around a game (an account, a checkout) is an app screen: use the normal checklist.

## What changes in the normal passes

| Pass in the [checklist](../../review/references/checklist.md) | On a game screen |
| --- | --- |
| 1 Task walkthrough | Walk a moment of play, not a form: what does the player need to know now, where are they looking, and what happens on the press? Then walk title to playing, pause and back, and end to the next match. |
| 2 Composition | Skip for the play screen: sections, density and stock-page checks are for apps. Use passes A and B below. On menus keep only: one clear emphasis, and nothing competing with it. |
| 3 Control by control | Keep real input on every control. Sizes come from the game principles, section 6, not the platform minimum. |
| 4 Heuristics | Keep. "Visibility of status" means passes A and B. |
| 5 WCAG | Keep contrast, focus, names, keyboard use, flashing and colour alone. A drag or hold needs a simple alternative. On the play screen, skip 320 reflow and 200% text; menu text still grows to 200%. |
| 6 Platform | Keep safe areas, system gestures and window behaviour. Skip tab bars, navigation bars, sheets, menu bars and other app conventions. |
| 7 Resize | Use the game presets. Skip dark mode: a game has one look. |
| 8 Tools | Doesn't apply. |

**Don't report as a problem:** no tab bar, title bar or Back button during play; custom
lettering and shapes; no dark mode; no loading or empty state during play; a fact that shows
only on change. **Do report** app styling on a game screen.

## Pass A: The busiest moment

- [ ] Judged over a real screenshot of the busiest moment. If there's none, say so in the
      verdict and list it under *Not checked*.
- [ ] Each fact needed mid-fight is on the character, at the aim point, or within about 74
      pt. Name each one that isn't, with its distance.
- [ ] Each edge item can wait 5 seconds.
- [ ] Displays and buttons cover at most 15% of a phone screen, and no character. Measure it.
- [ ] The player's character and every mark over the world reach 3:1 on the lightest and
      darkest ground.
- [ ] In grayscale, full, empty and unavailable still differ. As black shapes, items do.
- [ ] The pieces share one look, taken from the world.

## Pass B: Change and feedback

Open each play state, and replay each effect.

- [ ] Calm shows no aiming marks, hints or messages, and nothing at the edge moves.
- [ ] Every action that can be refused shows why, at the missing thing, before and on the
      press.
- [ ] The player's own success has the biggest effect. Danger shows its direction.
- [ ] No more than 3 flashes a second, no meaning by colour or sound alone, and reduced
      motion keeps the meaning.

## Pass C: Controls

- [ ] On every phone preset, controls clear both side insets, the home bar and the bottom
      centre. Play buttons are at least 90 pt, the main action 120, with dead gaps.
- [ ] Drive them: tap, drag to aim, drag back to cancel, press between two buttons, press
      two at once.
- [ ] On computer presets: no touch buttons, right key hints, and play by keyboard alone.
- [ ] The scheme suits the youngest player in the brief. Under 8: one thumb at a time, with no
      required hold or drag.

## Pass D: Menus

- [ ] One press from title to playing. One largest button per screen.
- [ ] Pause is always visible. Leaving asks again in a different place.
- [ ] With words hidden, each button can still be named (players under 9).
- [ ] The end screen talks about the match, not the player.

## Severity for games

Use the usual scale and these anchors:

| Rating | Typical findings |
| --- | --- |
| **4** | The game can't be played on a listed device or input: a control under the cutout, an action with no way to do it. Flashing over the limit. |
| **3** | A fight fact out of sight in the busiest moment; a refusal with no reason; a display covering the action; a required gesture the youngest players can't do; meaning by colour alone. |
| **2** | An edge item that shows when it needn't; play buttons under size; a piece that looks like an app; a second press between title and play. |
| **1** | Polish in one place that costs no time in play. |

A rule marked *Chosen* in the principles is a judgement, not evidence. A miss on one alone
is at most a 2, unless you saw it stop or mislead play.

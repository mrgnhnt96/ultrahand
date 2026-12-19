---
name: game
description: On-demand skill for a game's own screens. The user starts it by typing /ultrahand:game; when they ask for ultrahand's game skill in their own words, Claude runs it through the mobile, tablet or desktop skill instead. Designs a game's on-screen display, touch controls and menus. Do not use for app screens.
argument-hint: <what to design, e.g. "the in-match display for our phone and computer game">
disable-model-invocation: true
---

# ultrahand: game

Design what a game draws over its world (its display, or HUD), its touch controls and its
menus, as an interactive Claude artifact on sideways phones and computer screens. The rules
are in [references/principles.md](references/principles.md), each with a check and a source
in [references/sources.md](references/sources.md). The sizes are in
[references/presets.md](references/presets.md).

**On demand only.** This skill runs when the user types `/ultrahand:game`, asks for it in
their own words, or a design's `config.json` (or its page's `uh-config`) has
`"platform": "game"`. Later rounds on that design stay here. If Claude can't call it, read
this file and follow it: don't tell the user to type the command.

**What it reuses.** The canvas, explore, review, learning and handoff stages are the ones
the [mobile skill](../mobile/SKILL.md) uses. Below, "mobile step 4" means that step there:
follow it, with the changes named here. Don't follow its app rules (tabs, sheets, cards,
320 reflow, dark mode, composition audit) on a game screen.

**Lessons** and the **review gate** hold as they do there: read `design/LESSONS.md` before
step 1, and the user never sees an unreviewed design, apart from concepts. In
[lite mode](../lite/SKILL.md), which the user must ask for, skip step 3 and step 7.

## With the mobile and desktop skills

- **A game on phones and computers is one design here,** in one canvas with both preset
  groups. The facts, shapes and colours are shared. The displays are drawn separately
  ([principles, section 7](references/principles.md#7-computer-controls-and-one-game-on-both)).
- **This skill owns** everything seen while playing, plus the title, setup, pause, settings
  and end screens.
- **The app skills own** app-like screens around a game: an account, a shop's checkout, a
  community feed, a parents' page. Design those with `ultrahand:mobile` or
  `ultrahand:desktop`, in their own canvas, with the game's theme.
- For a platform fact (safe areas, system gestures, window behaviour), use the
  [mobile](../mobile/references/principles.md) and
  [desktop](../desktop/references/principles.md) principles. Where they disagree with the
  game principles on a game screen, the game principles win.

## 1. Gather requirements

Take what the request and the project already say. Ask, at most once, for what's missing:

- **The game:** what the player does second to second, the camera, how long a match lasts.
- **Devices and inputs:** phone sideways or upright, computer, controller.
- **Players:** the youngest age. Under 9 changes controls and menus
  ([section 8](references/principles.md#8-young-players)).
- **Facts:** everything the player must know, and when they need each one.
- **Actions:** each one, how often it's used, and every reason it can be refused.
- **Look:** the game's art, materials, lettering and colours. A theme file is used as in
  mobile step 1, but it describes the game's look, not an app's.
- **Real screenshots of the busiest moments,** at each device's shape: the most characters,
  effects and clutter at once, plus the lightest and darkest ground, and one calm moment.
  Take them from the running game or ask for them. With no game yet, draw a stand-in scene
  at true scale, and say in the presentation that the design hasn't met a real screenshot.

## 2. Decide the facts before any drawing

Read the principles in full. Then write `design/<flow>/facts.md`, one row per fact:

| Fact | Read when | Place | Shows | Full / empty / unavailable | Refusal |
| --- | --- | --- | --- | --- | --- |
| Ball in hand | Mid-fight | Character's hand, repeated on the throw button | Always | Ball / open hand / cracked glove | Empty hand shakes, dull sound |

- **Place** is *character*, *aim point*, *world*, *edge* or *menu*
  ([section 1](references/principles.md#1-where-each-fact-goes)).
- **Shows** is *always*, *on change*, *while true* or *on demand*
  ([section 2](references/principles.md#2-what-shows-always-and-what-only-on-change)).
- Drop a fact nobody acts on. If more than about five show always, look again.

Then choose a **control scheme** from
[section 6](references/principles.md#6-touch-controls), and a **layout** to start from:

| Layout | Fits | Watch for |
| --- | --- | --- |
| **On the character:** edges hold only lives and pause | One character, few facts, a close camera | Facts shrink when the camera pulls back: enlarge the body's states |
| **Around the aim point:** short arcs at the pointer or the path | Aiming all the time, mostly on computers | Clutter at the one place the player looks: three marks at most |
| **At the thumbs:** each button shows its own state | Phones, several actions | The thumb covers the button: put state on its rim or above it |
| **Top edge strip:** one row of players and time | Several players, or a count everyone follows | It's read between fights only: nothing urgent here |
| **Bare:** facts appear on change, then go | Exploring, slow play, expert players | New players miss what they were never shown |

Layouts combine: most action games on phones are *on the character* plus *at the thumbs*,
with a *top edge strip* for lives.

## 3. Explore with placements

When the placement or the control scheme is open, show 2–3 concepts first, as
[shared/explore/README.md](../../shared/explore/README.md) says. Use these axes: where fight
facts sit, the control scheme, and how much shows when calm. Build them as **screens**, not
greyboxes: flat shapes at true size over the busiest screenshot. This replaces the app
skills' blueprint. Skip it when the request fixes the layout, or for a correction.

## 4. Build the canvas

Follow mobile step 4 and the screen contract, with this skill's `references/presets.md`.

- **The screenshot is the background.** Put each in the screen as a `data:` image, about
  1600 px wide as JPEG or WebP, filling the frame to every edge, safe areas included. Crop it to the preset's
  shape; never stretch it. Let the viewer switch it, so `states` pairs a moment with
  its picture. Mark the image `alt=""` and describe the moment in the state's label.
- **Facts on the character** are drawn over the character in the picture, at its real size
  and place for that preset. If the design changes the character itself (a missing limb, a
  held item), draw that over the figure too.
- **States are play states,** not loading and empty: calm, busiest fight, about to act, each
  refusal, hit, low, out, paused, won, lost. Menus are separate `data-screen`s.
- **The display's own art.** Draw it in SVG and CSS from the game's shapes
  ([section 4](references/principles.md#4-the-displays-own-look)). No cards, pills, stock
  icons or system font. One look works in both canvas schemes: don't make a dark mode.
- **Show change in motion.** Each state change plays its effect once when the state opens:
  a press, a hit, a refusal, a fact arriving and leaving. Run it from `canvas.onState`, and
  give every refusal and hit a way to play it again, such as pressing the button itself. Nothing loops while calm. Under
  `prefers-reduced-motion`, drop shake and flashes and keep the change of shape.
- **Controls respond.** The stick appears under the pointer in its area, the main action
  taps and drags, a drag back cancels. Keys do the same on computer presets.
- **Phone and computer parts** switch on the preset's platform or a
  `@container screen` query: no key hints on phones, no touch buttons on computers.
- Size play buttons in px and text in `rem` with `cqh`, as the presets file shows.
- Describe a released game's screen or link to it. Never copy its art.

## 5. Design every preset

Go through the phones first, then the computer screens, then the checks. On each: edge
facts and buttons stay inside both side insets; the world runs to every edge; the character
isn't covered. On a wide screen, keep edge facts within the middle 16:9. Use the screenshot
taken at that shape.

## 6. Self-check

Check by looking and by measuring, on the busiest screenshot, at the smallest phone, the
middle phone and full HD. Fix every miss, or note why you accept it.

**Display**

- [ ] Every fight fact is on the character, at the aim point, or within 74 pt of one.
- [ ] Each edge item could be ignored for 5 seconds.
- [ ] The calm state has no aiming marks, key hints or messages, and nothing at the edge
      moves.
- [ ] On a phone, displays and buttons cover at most 15% of the screen, and cover no
      character. Give the measured number.
- [ ] Full, empty and unavailable differ in grayscale. Item icons differ as black shapes.
- [ ] The player's character and every mark reach 3:1 on the lightest and darkest screenshot.
- [ ] Text is 11 pt or more on phones and 18 px or more at 1080p, at 4.5:1 (3:1 when large).
- [ ] With the world hidden, nothing left looks like an app.

**Feedback**

- [ ] The player's own hit has the biggest effect.
- [ ] Every refusal shows at the missing thing, before the press and on it.
- [ ] Nothing is told by colour, sound or vibration alone.
- [ ] Nothing flashes more than 3 times a second. Shake has a setting.

**Controls**

- [ ] Play buttons are at least 90 pt and the main action 120 pt, with a dead gap between.
- [ ] Nothing is at the bottom centre, under a cutout on either side, or on the home bar.
- [ ] The target is marked before the action, and an aim can be cancelled.
- [ ] Sides can be swapped, and buttons moved and enlarged. Every key can be remapped.
- [ ] The whole game, menus included, works with the keyboard alone on a computer.

**Menus**

- [ ] One press goes from the title to playing.
- [ ] Each screen has one clearly largest button. With players under 9, it has 3 choices at
      most, and every button is clear with its word hidden.
- [ ] Leaving a match asks again in a different place.
- [ ] The end screen talks about the match, and Play again is one press.

**Young players (under 9)**

- [ ] Every action works with one thumb at a time, with no required hold, drag or pinch.
- [ ] Menu buttons are at least 120 pt, and corner buttons 60 pt.

## 7. Review the round

Mobile step 7, with these in the brief, as facts only: `Platform and sizes: game, …` (the
word **game** is what makes the reviewer use
[references/review.md](references/review.md) in place of the app checks), the devices and
inputs, the youngest player's age, and the paths of the screenshots and `facts.md`. Pass the
screenshots' folder with `--add-dir`.

## 8. Present

Mobile step 8. In place of the section map, give the facts table in a few lines: what's on
the character, what's at the edge, what appears only on change. Name the control scheme and
why. Say which rules were *Chosen* or tested only on adults, and what play-testing should
settle. Notes on the canvas work the same way.

## 9. Learn

Mobile step 9. Record lessons under the skill name `game`. A play-test result that beats a
*Chosen* rule is a lesson too.

## 10. Hand off

Once approved, anchor the screens as in mobile step 10. A game engine can't run the spec
check, so write `design/<flow>/HANDOFF.md` by hand: the facts table; each piece's anchor,
size, place (which corner or which point on the character) and how it scales; each effect's trigger, length
and reduced form; the control mapping; the exported SVGs; and one screenshot per
state at `phone` and `full-hd` to compare with. For a game whose interface is web or
Flutter, use the [handoff spec](../../shared/handoff/README.md) for its menus as well.

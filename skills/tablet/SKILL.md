---
name: tablet
description: Use only when the user asks to design a tablet UI screen or flow (split view, adaptive layouts, touch plus pointer), corrects one, says they left notes or comments on one (or just "on the design", with no platform or link named), hands an approved one off to be built, asks for ultrahand's lite mode for one, or states a lasting design preference for a tablet app. Do not use for phone, desktop, or non-UI work.
---

# ultrahand: tablet

Design tablet screens as an interactive Claude artifact. The artifact switches between
iPad and Android tablet sizes in both orientations, snaps to split widths (1/3, 1/2, 2/3),
and reflows live while you drag a window from full width down to 320. Every rule you apply
is in [references/principles.md](references/principles.md), and each rule cites
[references/sources.md](references/sources.md). The sizes, splits and size classes are in
[references/presets.md](references/presets.md).

**Lessons:** before step 1, read the project's `design/LESSONS.md` and apply the
lessons for this skill. They record what the owner has already corrected, so don't repeat
those mistakes. See [shared/learning/README.md](../../shared/learning/README.md).

**Review gate:** the user never sees an unreviewed design. Every round (the first draft
and every revision, however small) ends with step 7, which you start yourself without
being asked. An independent reviewer checks the built canvas, you fix what holds up,
and only then do you publish or present. The two exceptions are explore concepts and the
blueprint (below): the owner reviews those, and the gate applies again to the full design.

**Lite mode, opt in only:** when the user typed `/ultrahand:lite`, asked for lite mode in
their own words, or the design's `config.json` (or its page's `uh-config`) has `"mode": "lite"`, follow
[skills/lite/SKILL.md](../lite/SKILL.md): no explore, blueprint or independent review.
This is also the way in when the user asks for lite and `/ultrahand:lite` can't be called:
that skill is user-invoked only, so run lite from here rather than asking the user to type
it. Never choose lite yourself.

**Games are separate:** a game's own screens (the display during play, touch controls, its
menus) have their own on-demand skill, and this one's app rules don't fit them. When the
user asked for ultrahand's game skill in their own words, or the design's `config.json` (or
its page's `uh-config`) has `"platform": "game"`, read and follow
[skills/game/SKILL.md](../game/SKILL.md) instead of the steps below. When they asked for a
game screen without naming it, don't design it here: say in one line that
`/ultrahand:game` does this, and stop. An app about games is an app: carry on.

## 1. Gather requirements

Ask only for what you can't infer. Settle these before drawing:

- **Platform:** iPadOS, Android, or both. If both, use 48-unit targets and platform-neutral
  patterns.
- **Scope:** one screen or a flow. For a flow, list the screens and how people move between
  them: sidebar or rail, list to detail, sheet, popover or new window.
- **Primary task:** the one thing each screen is for, and which canonical layout fits it
  (list-detail, supporting pane, feed, or a single pane).
- **Real content:** names, lengths, counts and the longest plausible strings. Don't design
  with lorem ipsum.
- **Data states:** what loads, what can be empty, and what can fail or go offline.
- **Inputs:** touch only, or also a keyboard, trackpad or mouse, or Pencil. Assume all of
  them are possible unless told otherwise.
- **Multitasking:** what people do beside this app (side-by-side reference, dragging content
  in or out). Expect windows from 320 wide to full screen.
- **Constraints:** brand colours, fonts, an existing design system, and whether it's a
  native app or the web.
- **Theme:** look for the project's theme (`design/THEME.md`, `*.tokens.json`; see
  [shared/theme/README.md](../../shared/theme/README.md)) before choosing any colour, size
  or spacing. If there is one, design with it: run `node
  "${CLAUDE_PLUGIN_ROOT}/shared/theme/css.mjs" <tokens.json> --style --out theme.html`, pass
  `--head theme.html` to the build, use only its custom properties (`var(--color-surface)`,
  `var(--space-gap-group)`), and reuse the components in its inventory. When the design
  needs something the theme lacks, use the nearest token and list the addition under open
  questions; don't invent a value. With no theme, follow the non-negotiables in
  [shared/theme/rules.md](../../shared/theme/rules.md) and offer the `theme` skill.

### Explore, when the request is open

When the request leaves the structure open, or the owner asks for concepts or options,
explore before the full design, following [shared/explore/README.md](../../shared/explore/README.md).
Make 2–3 concepts that take different positions on the decisions that matter
(navigation, density, how the main task works, what the screen leads with). State each
position in one line. Build each concept in its own subagent from a brief with only the
requirements, the theme and that position. Each concept is the key screen plus one
transition at `ipad`, built as a greybox when the bets are about structure (then up to 5)
or as a screen when one depends on how it looks or feels. Show the concepts side by side
in one canvas, built with `--concepts`, and let the owner pick or mix. Then compose the
chosen direction (steps 2–3) and show its blueprint.
Skip explore for a specific spec, a correction or notes. When the owner asks for "N
options for <section>", vary only that section, as the README describes.

## 2. Read the references

Read `references/principles.md` and `references/presets.md` before you design. Use the
platform's own patterns (sidebar or rail, split view, popovers, menu bar commands) rather
than inventing new ones.

## 3. Compose the screen

Components that each pass their checks can still add up to a messy screen. Before you
build, plan how they form sections and how the sections form the screen, using the
plugin's composition rules in
[shared/composition/principles.md](../../shared/composition/principles.md):

- **Write the section map.** For each screen list its sections (a sidebar, a list pane, a detail pane with its toolbar, and an inspector), each one's single
  job, its members ordered by how often they're used, and its one emphasis. Say what is
  primary content and what is chrome: the content dominates and the chrome recedes.
- **Group with space.** Gaps inside a group are clearly smaller than gaps between groups;
  add a container only when space can't show the group.
- **One look per role, one emphasis per section.** Same role, same style; status and labels
  never look like buttons; the strong accent goes to one thing per section, and selected
  states use a quieter treatment.
- **Keep it small.** About three type sizes, one fact in one place, frequent members in
  view and rare ones behind a menu. When a change adds something, reorganise first and
  add only what earns its place.

### Blueprint, before the full design

Before you build, show the owner a blueprint, following
[shared/blueprint/README.md](../../shared/blueprint/README.md#the-blueprint-stage). Write
the section map as `blueprint.json` and the components it needs as `parts.json`: reuse the
theme's inventory first, and propose a new part only for what it can't do. Build the
greybox with `--blueprint` and the parts sheet with `parts.mjs`, check them lightly (no
independent review: the owner reviews it), publish both with the `db` capability and
present them. Then stop and wait for the owner: read their notes, iterate, and go on to
step 4 only once they approve. Each note must show in the rebuilt greybox (`inline` for
items side by side, a field's `action` for a control inside it). Never write a note into
the words, and say which note the greybox can't show rather than republish it unchanged. Build the full design from the approved blueprint, and fold
the approved new parts into the theme with the `theme` skill's evolve flow. Skip it for a
correction, notes on a published design, a small change, or when the owner says to go
straight to the design, and say so in one line.

## 4. Build the canvas artifact

Build on the plugin's shared resizable canvas (`shared/canvas/`; its `README.md` has the full
contract). Write the screen as `screen.html` and the design's own settings as `config.json`
in a working folder, then build:

```sh
node "${CLAUDE_PLUGIN_ROOT}/shared/canvas/build.mjs" \
  --presets "${CLAUDE_PLUGIN_ROOT}/skills/tablet/references/presets.md" \
  --config config.json --screen screen.html \
  --title "<design name>" --out index.html
```

Publish `index.html` as an artifact, with the capabilities `{ "db": {} }` so the
user's canvas notes can reach you, only after the review in step 7. From `references/presets.md` the canvas gets:

- **Full screen:** `ipad-mini` 744, `ipad` 820, `ipad-13` 1032 and `android-tablet` 800.
  Rotate gives each in landscape.
- **Split view:** `ipad-split`, `ipad-13-split` and `android-split`, the landscape device
  with your app on one side of a divider. The divider snaps to 1/3, 1/2 and 2/3 (drag it,
  or focus it and press the arrow keys); Full is the full-screen preset in landscape.
- **Free resize:** drag handles from the preset size down to 320 × 450.
- **Checks:** 320-wide reflow, and landscape with the keyboard up (1180 × 420).

While dragging, the layout must **reflow live**. Going from full width to half width has to
re-render continuously, crossing the 840 and 600 breakpoints with no reload and no lost
state. The readout shows the current width and its size class (compact, medium, expanded,
large).

- **`config.json`** sets `title` and `states` (e.g. default, loading, empty, error). For an
  Android-only design set `"initialPreset": "android-tablet"`; for iPadOS and Android
  together set `"minTarget": 48`.
- **Screen contract:** one `<template id="uh-screen">` with `[data-screen]` sections, and
  `data-nav`, `data-nav-replace`, `data-nav-back` and `data-show-state` for clicks. Lay out
  by **size class** with `@container screen (width >= 600px)` and `(width >= 840px)`, or
  the viewport's `data-width-class`, never by preset or `@media`. Pad edges with
  `var(--uh-safe-*)`, declared on `[data-screen]` (`:host` can't see them). Text in `rem`;
  hit areas, icons and gutters in px, so 200% text grows the words, not the controls.
  Colours with `light-dark()`. Behaviour goes in
  `window.ultrahandSetup = function (canvas) { … }`.
- **Screens per page:** keep a page to about 12 `[data-screen]` sections, so the owner can
  review it in one sitting. A screen is a place a person goes. A variant of one (failed,
  stopped, empty, 3 selected) is a state (`data-show-state`) or something the screen's own
  controls open, not another screen. Split a whole-app redesign into one page per area.
  When a page still has more than about 10 screens, give each a `data-group` (or titles
  like "Goal · Waves"): the screen picker then lists the groups beside a short list of
  screens. A `data-title` is the screen's name only ("Today", "Moving a widget"), never a
  description after it: the dock shows it as the title.
- **Built-in toggles:** light/dark, 200% text, the state picker and show tap targets. Don't
  build your own. Call `canvas.refresh()` after opening a sheet, popover or menu.
- **Pointer and keyboard are always live:** the viewer drives the artifact with a mouse and
  keyboard, so give every control a hover state, a right-click context menu where the
  platform has one, visible `:focus-visible` focus and shortcut hints. Check touch with the
  tap-target overlay. Don't hide any of this behind a toggle of your own.
- In windowed iPad states, keep leading toolbar buttons clear of the top-leading window
  controls.
- Make the main flow clickable: navigation switches, rows select or push, panes hide and
  show, and sheets and popovers open and close. Never use `alert`, `confirm` or `prompt`.

## 5. Design every size class

Work from wide to narrow, and fix each problem at the size where it appears:

1. **Expanded / large, landscape full screen** (e.g. `ipad` 1180): choose the panes,
   navigation (sidebar or rail) and density. Cap line lengths and control widths.
2. **Medium, portrait full screen and 2/3 split** (e.g. 820, 787): collapse to fewer panes,
   with a rail or a top tab bar.
3. **Compact, 1/2 and 1/3 split** (e.g. 590, 393): the phone layout, with a bottom bar or
   tab bar, one pane at a time and Back to the list.
4. **Drag** slowly from full width to 320 and back. Check that the selection, scroll
   position and typed text survive. Check that list-detail keeps the open detail when it
   narrows, and selects that item when it widens.

Then check the extra cases: 320-wide reflow, landscape with the keyboard up, and the
`android-tablet` preset (if Android is in scope) in both orientations.

## 6. Self-check before the review

Go through every item. Fix any failure, or name it and say why it's acceptable.

**Composition** (run the composition audit at the largest and smallest size, or check by eye: open the
screen with `node "${CLAUDE_PLUGIN_ROOT}/shared/input/drive.mjs" open <page> --size <WxH>`, then
`node "${CLAUDE_PLUGIN_ROOT}/shared/input/drive.mjs" do "${CLAUDE_PLUGIN_ROOT}/shared/composition/audit.mjs" --out audit`
and `drive.mjs close`; `--out` is required, as the audit saves a blurred screenshot):

- [ ] Blurred, the screen shows the intended sections, and the primary content draws the eye
      first. No unintended bright spot.
- [ ] Each section has one job, its members grouped by function and frequency, with gaps
      between groups clearly larger than gaps within them.
- [ ] Each section has at most one strongly emphasised element; selected states are quiet.
- [ ] One style per role: count the control styles in each section and justify any extra.
      No label or status looks like a button.
- [ ] Rows and sections align to shared edges; about three type sizes on the screen.
- [ ] No fact shown twice, and nothing on screen that doesn't serve a task here.
- [ ] After a round of changes: list what it added; the screen is no busier than it needs
      to be.
- [ ] Only theme values: no raw colours, no spacing off the 8-point scale, no type sizes
      outside the scale, and inventory components reused rather than rebuilt
      ([shared/theme/rules.md](../../shared/theme/rules.md) NN-1, NN-2, NN-6, EV-4).
- [ ] Not the stock template: go through the list in SCR-7
      ([shared/composition/principles.md](../../shared/composition/principles.md)) and the
      theme's banned list, with the audit's `screen` line for typefaces and accent hues.
      Change each match, or keep it and give the reason when you present; once the owner
      agrees, record it as a lesson so reviews stop flagging it. Platform patterns such as
      a sidebar, split view or popovers don't count.

**Components and platform:**

- [ ] The layout switches by width class (600 / 840), not by device. Every feature is
      reachable at every width, from 320 to full screen.
- [ ] Resizing reflows live and keeps selection, scroll, input and playback. Nothing resets
      at a breakpoint.
- [ ] Navigation fits the width: a bottom bar at compact, and a rail, top tab bar or sidebar
      above it. There are five or fewer top-level tabs, none hidden or disabled.
- [ ] Multi-pane layouts follow a canonical pattern. Selection is highlighted in each pane,
      hidden panes have more than one way back, and no detail pane is left empty.
- [ ] Nothing stretches: buttons, fields, sheets, dialogs and images have max widths, and
      text has a readable line length.
- [ ] Sheets, popovers and dialogs fit the window at every size: shrinking it while one is
      open keeps it on screen with its body scrolling, and no px height or `min-height` set
      from script outgrows the window (`min-height` beats `max-height`) [CSS-MINMAX].
- [ ] Tap targets are at least 44 × 44 pt (iOS) or 48 × 48 dp (Android) and never below
      24 × 24, even with a pointer. Primary content sits in the centre and frequent
      controls are reachable from the side edges.
- [ ] Nothing interactive sits under the status bar, home indicator, taskbar or the iPad
      window controls, in either orientation.
- [ ] Pointer: every control has a hover state, right-click and touch-and-hold open a
      context menu, and nothing is available only on hover.
- [ ] Switching items, closing a panel or dismissing a sheet never loses typed text; Undo
      survives two deletes in a row and returns the item to its pane.
- [ ] Keyboard: main flows work with Tab and the arrows, focus is always visible, standard
      shortcuts work, and Esc closes, cancels or clears.
- [ ] Every drag-and-drop has a non-drag alternative, shows valid targets and can be undone.
- [ ] Both orientations work, and the focused field stays visible in landscape with the
      keyboard up.
- [ ] The layout survives 200% text, and contrast is at least 4.5:1 for text and 3:1 for UI
      in **both** light and dark mode.
- [ ] Loading, empty and error states are designed for each pane, not just the screen.
- [ ] The design works at 320 wide without horizontal scrolling.

## 7. Review the round, before the user sees it

Start the review yourself after every round: the first draft and every later change the
user asks for, however small. The reviewer runs the ultrahand review method in its own
headless session and gets only the built canvas and a brief of facts, never your
reasoning. Follow [shared/review/README.md](../../shared/review/README.md):
keep each round in `rounds/<n>/`, write the brief and run
`node "${CLAUDE_PLUGIN_ROOT}/shared/review/launch.mjs" --data "${CLAUDE_PLUGIN_DATA}" review --brief rounds/<n>/brief-<k>.md`,
review the first round whole and later rounds by their diff (whole again when something
shared changed), fix the findings that hold up, then publish. Stay on the task: a later
round changes only what the user asked, gets one review, and fixes only the findings
that round caused; problems that were already there are listed for the user, not fixed. Until the review has run,
don't publish, share a link or screenshot, or say the design is ready. If the runner
can't start, use the README's fallback. Skip the review only in lite mode (above) or when the user says to skip
it this round, and say that you skipped it.

## 8. Present

Share the artifact link with one line on the review first, saying what it caught and what
you fixed (for example "Review caught 4 problems (1 major: two toolbar buttons for one
action); fixed all 4."). Then, in a few lines, state the section map (each section's job and
emphasis), the key decisions and the principle behind each (cite the source key), how the
layout changes at each width class, any self-check item you accepted with a reason, and any
proposed theme additions (for the `theme` skill), and any open questions.
End with the **Review** note: its scope, what's left and why, and what it cost.
Tell the user they can mark up the design instead of sending screenshots: Comment (or `C`),
click to drop a pin or drag to mark an area, then tell you they left notes. The notes save
themselves to the artifact's database. When the user says they left notes or comments, read
them yourself with `ArtifactData` (`list`, collection `uh-notes`, on the artifact's URL;
with the claude-artifacts tools it's `db_list`) instead of asking them to paste. They are
not the artifact's comment threads: `read_comments` comes back empty for them, so never
report "no comments" from it. If the user names no design, run that list on their most
recently changed designs, newest first, until one has open notes (notes without `addressed`). Each note has its `text` and a `where` naming the screen,
state, frame size, element and selector: act on them as change requests, without asking for
images. Skip notes that have `addressed`: they're done. A note with a `lastReply` was
reopened: that change didn't settle it. After you publish
the new version, mark each note you acted on by merging
`{ "addressed": "<ISO time>", "reply": "<one line on what changed>" }` into `uh-notes/<id>`
(`db_write` op `merge`, with the version the list gave as `ifVersion`). The canvas then
hides its pin unless the viewer turns on Show addressed. Leave a note you didn't act on
open, and say why. If the list comes back empty, the page may not have the `db` capability or the
viewer isn't an editor of the artifact, and only editors can comment: ask them to check they're
signed in and have editor access.
If you can't read them at all (the tool isn't available or fails), say so, name the read
you need, and stop there: don't offer pasting, copying or screenshots as a way round it.

## 9. Learn

When the owner corrects the result, states a lasting preference ("we never…") or
dismisses a finding as intended, add a lesson to `design/LESSONS.md`. When the correction
shows that this skill, its rules or its scripts are wrong for any project, also write a
plugin report, and always log it in LESSONS.md. Afterwards run
`node "${CLAUDE_PLUGIN_ROOT}/shared/learning/size.mjs" design`, and if it says
`compact: yes`, offer to compact the records. All three are in
[shared/learning/README.md](../../shared/learning/README.md).

## 10. Hand off the approved design

When the owner approves the full design for building, or asks for a handoff, run the
handoff stage in [shared/handoff/README.md](../../shared/handoff/README.md), so the
implementer builds from a spec, not a picture. Skip it while the design is still being
explored or reviewed, and say so in one line.

1. **Anchor the screen.** Give every `[data-screen]`, section (`data-section`) and member
   (`data-member`) in `screen.html` a `data-uh` anchor by the README's
   [anchor rule](../../shared/handoff/README.md#anchors), such as
   `lists.your-lists.new-list`. Rebuild and fix every `without a data-uh anchor` warning.
   Anchors change nothing visible, so they need no review round.
2. **Generate the spec** with `shared/handoff/spec.mjs`, as the README's
   [step 2](../../shared/handoff/README.md#2-write-specjson) says, with this skill's
   `references/presets.md`: print the measuring steps, run them on the built design, then
   write `design/<flow>/spec.json` from the blueprint, parts, theme and measurements. Fix
   or note each warning. Its `shots` come out as `ipad-split` and `ipad-13`.
3. **Attach the brief.** Copy `"${CLAUDE_PLUGIN_ROOT}/shared/handoff/implement.md"` to
   `design/<flow>/HANDOFF.md` beside the spec, and check both into the project.
4. **Tell the implementer**, with the spec, the brief and the artifact link: put the same
   anchors in code; build parts first, then the shell, then each content section in spec
   order; check each section against the spec before starting the next (tier 1), take one
   screenshot pair per screen at the `shots` presets (tier 2), and run one full review of
   the flow at the end (tier 3). No full-screen screenshots to check each section. When
   you build it yourself, follow the brief the same way.
5. **Run tier 1 with the check command** after each section, from the project root, scoped
   to that section's anchor (the brief's "Run tier 1"; `<ultrahand>` there is
   `${CLAUDE_PLUGIN_ROOT}`). Web: `node "${CLAUDE_PLUGIN_ROOT}/shared/handoff/diff.mjs"
   --spec design/<flow>/spec.json --url '<url with {screen} and {state}>' --screen <section
   anchor>`. Flutter: anchors are `Semantics(identifier: '<anchor>')`, each screen's states
   come from `uhScreen(screen, state, themeMode)` in `test/uh_screens.dart` (null when the
   app can't show one), and the check is `node "${CLAUDE_PLUGIN_ROOT}/shared/handoff/diff.mjs"
   --spec design/<flow>/spec.json --flutter . --screen <section anchor>`, with no device,
   emulator or web build. Fix every miss before the next section.

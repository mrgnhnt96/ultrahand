# shared/canvas

The canvas is the resizable harness that every ultrahand design skill renders its screen into. A skill writes a screen and a config, builds one self-contained HTML page with `build.mjs`, and publishes that page as a Claude artifact.

The page gives the viewer:

- **A device frame.** Phone, tablet (with split view and the iPad window controls), desktop window, or bare. Every edge and corner resizes it: each edge is a hit strip along its full length, with a grip in the middle. The frame grows evenly about its centre and the zoom holds while you drag, so the edge you hold follows the pointer; at Fit it re-fits once you let go. Esc cancels a drag. Each grip is also a slider (the WAI-ARIA slider pattern): Tab to it, or click it, then Up/Right grow it by 1px and Down/Left shrink it (10px with Shift; Left/Right follow the pointer on a divider at the trailing edge), PageUp/PageDown move 100px, and Home/End go to the limits.
- **A readout.** Top left, over the stage, it shows the preset name, the width and height, and their size classes ("Large phone · 430 × 932 · compact width · expanded height", the classes in plain muted text). It also says what Preview changes from the defaults ("Dark · Text 200%"), "Commenting" while comment mode is on, the size-limit flag ("at min width 640") and the hit-target result. It takes no input and is never the only place a control lives; below 640px the size classes leave it (they stay in the frame-size button's tooltip).
- **Frame size.** The platform skill's presets are icon buttons in one segmented group at the start of the dock, one icon per preset group (phone, tablet, split view, laptop, monitor, window, checks…). Where buttons share an icon shape (the small, medium and large phone), each carries a 10px tag: the first letter of its name (S, M, L), or its width when the letters clash. A group with one preset selects it on press; a group with several opens a popover listing each preset's icon, name and W × H, with a tick on the current one. Tooltips give the name and size, or the group name and "N sizes". The selected group has a quiet fill, a 1px border and a short ink bar under its icon; hover fills. When the frame is rotated or resized away from a preset, the readout says so by name ("Large phone · resized", "Large phone · rotated"); "resized" is worked out from the values, so dragging back to a preset's size selects it again. There are no Width or Height fields: the grips and their keys set any size. Rotate, after the presets, swaps the orientation, including safe areas. For a window or bare frame it is dimmed, with a tooltip that says it turns phones and tablets only, and below 700px it leaves the dock.
- **Review toggles:**
  - Light / Dark
  - Text 100% / 200%
  - a State picker (default, loading, empty, error…)
  - Tap targets (Hit targets for windows), a switch in the Preview panel that outlines every interactive element and marks any under the platform minimum. It is the only canvas control that uses the accent color while on; other selected states stay quiet. While it's on, the readout shows the result: "all ≥ 44px" or "3 targets under 44px", plus "1 under window controls" when a control overlaps the drawn iPad window controls, which it then outlines. The open panel shows a copy of the result beside the switch, and Reset puts every Preview setting back to the defaults (disabled while they are).
  - Zoom: the dock's zoom pill shows the zoom ("71%") and opens a panel with −, the current zoom, +, Fit and 100% (Fit and 100% are `aria-pressed` while they hold). − and + step through 10–400%. A step goes to the next stop at least 5% away, so Fit at 71% steps in to 100%, not 75%; past the last stop it goes to the limit. At either end the button stays focusable and reports `aria-disabled`. A zoom shortcut flashes the panel, and screen readers hear "Zoom 75%" once the zoom has settled for half a second (`#uh-zoom-live`). Fit leaves a 48px margin round the frame and keeps clear of the readout, the dock and the comment hint's place above it (kept whether or not comment mode is on, so turning it on or off never moves the frame), so the grips stay in view, and never goes above 100%. Ctrl or ⌘ with the wheel, or a trackpad pinch, zooms at the pointer. Shortcuts: Ctrl or ⌘ `=` and `−`, Ctrl or ⌘ `0` for 100%, Ctrl or ⌘ Shift `1` for Fit. They act on the canvas only while the pointer is over the stage or focus is in it; elsewhere, such as in the dock, they are the browser's own page zoom.
  - Panning: the stage pans at least half its own size (or half the frame, if larger) past every edge of the frame. Scroll, hold Space and drag (also right after clicking a dock button, while the pointer is over the stage), or drag with the middle button. Esc during a pan puts the scroll back. Wheel scrolling over the screen scrolls the screen first. Fit, 100%, Rotate and a new preset recentre it.
  - Canvas colors: Auto / Light / Dark for the canvas's own colors, separate from the screen's Light / Dark. It is set rarely, so it sits in the `?` panel rather than the dock.
- **Comments on the design.** Comment and its notes are one split pill in the dock: the left half, an icon (or the `C` key), turns on comment mode, leaving a menu, popover or dialog open in the screen as it is (and, with `C`, a popup open on hover: see [below](#hover-popups)), and wears a ring in the pin color while it is on, and the right half, the note count, opens the Notes panel. In comment mode, hovering with a mouse or pen outlines the element a click would pin to with a thin dashed line (the screen itself gets none), so you can aim before clicking; a click on the screen drops a numbered pin (each note keeps its number for good, so deleting one never renumbers the rest), a drag marks an area, and either opens a comment box (`Ctrl`/`⌘` `Enter`, `Esc` and a click elsewhere all keep what was typed; only Cancel discards it). On touch, a tap drops a pin, a swipe scrolls the screen (then the stage) and carries on when the finger lifts, and a press held still for half a second outlines the element under it, then a drag from there marks an area. From the keyboard, `C` (or Comment pressed with `Enter` or `Space`) turns comment mode on with focus on the layer over the screen (a tab stop while comment mode is on), outlining the first element in view: `↑` `↓` move an outline through the screen's elements in reading order, `←` goes out to the element holding the outlined one and `→` back in, `Home` `End` go to the first and last, `Enter` pins the outlined element at its centre and `Shift` `Enter` marks an area round it; each move is announced (and the first and last element say so), and saving the comment puts focus back on the layer. The hint just above the dock gives the gestures for what is in use: the mouse, touch, or the keys while the layer has keyboard focus. When comment mode ends with focus on the layer or a pin, focus goes to Comment, or, when a key turned it on from inside the screen, back to the element that had it, so the next Esc reaches a dialog there. A pin is anchored to the element under it, and an area is redrawn around the elements it covers, with the margin it was drawn with, so both follow the design through resizes, reflows and scrolling. Pins show only on the screen and state they were left on. A note left inside a dialog, popover or menu open in the screen keeps its kind, accessible name and selector (`overlay`: the name is its `aria-label`, `aria-labelledby` text or first heading), and `where` says so; an area drawn a little past one, round what's in it, counts as inside it; when what it was left on isn't showing, its comment box says which to open again ("It was left on “Copy link” in the “Share trail” dialog: open it again to see it"). A note made inside an element marked `data-note-state="pressed"` (with an optional `data-note-state-label`) records that state as `cellState`, not the State picker's: a sheet that shows several states side by side marks each cell so, and its notes show whatever state the picker is on. A note left at another frame size has a hollow pin, and its comment box has a "View at 430×932" button that puts the frame back to that size. The Notes panel lists every note, grouped by screen with the current one first once they span more than one; the list scrolls between a fixed header and footer, so the footer stays in view however long it gets. Opening a note goes to its screen and state, a trash button on each row deletes it at once, with Undo in the panel, `+` adds a note about the whole screen (the keyboard route), and Clear all (also undoable) sits in the header; when the list holds other people's notes it reads Clear mine and leaves theirs. A line under the list says where the notes are: saved with the design, some only in this browser so far (with Save now), or only in this browser so Claude can't read them.
  - **Saved with the design.** Where the page was published with the `db` capability, each note is a document in the artifact's database, collection `uh-notes`, keyed by the note's id, with its `text`, its number, the raw position fields, and `where`: the screen, state, frame size, element and selector in one readable block. Claude reads them with `ArtifactData` (`list`, collection `uh-notes`; `db_list` in the claude-artifacts tools) when the user says they left notes or comments, so nothing is copied or pasted. They aren't the artifact's comment threads, so `read_comments` never shows them. Saving, deleting, Clear all and Undo write through; every viewer of the artifact sees the same notes, live, and rows from other people say so. Each note carries an `author` key (a random id kept in the viewer's browser). Notes are also kept in the viewer's browser: a note the database hasn't confirmed shows "This browser only" on its row and is never replaced by the database's copy, and a note saved before the database answered goes up with the viewer's next change or Save now.
  - **Editors only.** On a published design, only the artifact's editors (and its owner) can comment. The canvas asks the platform with `user.canEdit()`, which needs no declared capability. For anyone else (a Contributor, Commenter or Viewer, or someone signed out), the Comment button wears a lock, and pressing it or `C` opens the Notes panel, which says to ask the design's owner for editor access. They can still read the notes (each opens as plain text marked Read only, as someone else's note does for an editor) and see their pins, but not add, change or delete any, except to delete a note of their own that never left their browser. A press of Comment made before the role is known waits for it. A canvas opened outside Claude (a local file) has no roles, so anyone can comment there and the notes stay in the browser.

  - **Addressed notes.** Once Claude has acted on a note, it merges `addressed` (an ISO time) and an optional `reply` (one line on what changed) into the note's document. The canvas then hides that note's pin and area, and leaves it out of the Notes list and the dock's note count, which count only open notes. When any note is addressed, a **Show addressed (n)** switch at the top of the Notes panel brings them back: grey pins and badges, rows marked "Addressed", and the comment box says what Claude did. The choice is kept in the viewer's browser. Addressed pins are grey (the same grey in both schemes) with a check on the corner. The header count reads "n open" once a note is addressed, and while addressed notes are hidden, Clear takes only the open ones ("Clear open"). Opening an addressed note always shows its pin. Its comment box has **Reopen**, which takes effect on Save (Cancel drops it), and saving changed words reopens it too; either way `addressed` and `reply` go, and the reply is kept as `lastReply`, which the row ("Reopened") and `notesText()` show.
  Each note says where it is in terms Claude can act on: the screen, state, frame size and preset, scheme and text size, the element under a pin (and the control it sits in) or the elements an area covers, a selector, and a position in screen px. Notes survive a reload and a republish to the same link.
- **Keyboard:** every dock control is one tab stop, and the preset group is one stop too, with the arrow keys moving within it. The only single-key shortcuts are `C` (comment), `?` (shortcuts), `G` (the screen picker), `[` and `]` (previous and next screen), plus the grip keys; all of them are ignored in text fields, and all but `C` inside the screen. `C` works from inside the screen too, unless the screen handled the key (called `preventDefault`) or focus is in a field, where `Alt` `C` does it (`Ctrl` `Option` `C` on a Mac, since `Option` `C` types ç), so a dialog open in the screen (which keeps focus, and closes on Esc) can still be commented on. The `?` button at the end of the dock, or the `?` key, opens Help: every shortcut (pan, zoom, zoom step, 100%, Fit, grip keys, Esc to cancel a drag or pan, the preset arrows, the screen keys, and the keys in the screen list) and the Canvas colors. Key caps read ⌘ and ⇧ on a Mac and Ctrl and Shift elsewhere. While focus is inside the screen, the other canvas keys (`?`, `G`, `[`, `]`, zoom) leave it alone; an Esc the screen doesn't use moves focus out to the stage (with a focus ring), The canvas never cancels the screen's Esc: if it closed a dialog or menu, cleared a field, or moved focus, focus stays in the screen for that press.
- **Dock layout.** There is no top toolbar: the stage takes the window, and a floating dock sits at the bottom centre in three groups: **Frame** (the presets and Rotate), **View** (the screen picker, the Zoom pill and the Preview pill) and **Comments** (the Comment │ notes split and `?`). Every button that opens a panel (the screen picker, Zoom, Preview and the frame-size fold) has one quiet style: no border, a caret, and a fill on hover. Only the preset group and the Comment │ notes split have a border. Fit and recentring keep clear of the dock plus a margin. There is no native `<select>` anywhere.
  - **Panels.** Each pill opens a panel above it. Esc closes it and puts focus back on its button, in one press from any control inside (hiding a tooltip in the same press); a click outside closes it; arrows move inside (in the preset lists they only move focus, and Enter, Space or a click applies a size, so Esc leaves the frame as it was); opening one puts focus on its checked item, scrolled into view. Tab past either end of a panel goes back to its button or on to the next dock control.
  - **Tooltips.** Every chrome control has a custom tooltip (there is no `title=` in the chrome): it shows after 150ms of hover, at once on keyboard focus, and at once when moving from one control to the next. Over the dock it sits above the control; inside a panel, beside it. It stays while hovered, and Esc dismisses it. It is never the only place for anything a viewer needs: the same words are in the control's label or `aria-describedby`.
  - **Preview** is an eye with a dot while anything differs from the defaults; its label lists the changes ("Preview, changed: Dark, Text 200%"). Its panel has State (one row while the names fit in 420px, then a list in up to three columns), Colors (sun and moon icons named Light and Dark), Text size (Normal and Large, tooltips "100% text" and "200% text"), and a Hit targets switch with Reset.
  - **Screen picker** (shown with two or more screens): a "Group › Screen" button opens a two-pane list, see [Navigation](#behaviour).
  - Below 800px: the group name in the screen button is cut to about 8 characters.
  - Below 700px: Rotate leaves the dock when it can't turn the frame.
  - Below 640px: the presets, Rotate and `?` fold behind one button showing the current preset's icon. Its panel lists every preset, then Rotate and Shortcuts. The screen button shows an icon and its caret, with the screen in its label and tooltip. Carets show at every width.
  - The problems button (shown after a canvas problem is dismissed) is "⚠ 3" in the dock; its name stays "3 problems". The dock fits on one row with nothing clipped from 320px up, with or without it.
  - Focus follows a control that folds away: if the focused control or the button of an open panel leaves the dock as the window narrows, the panel closes and focus goes to the button that now holds it (a preset or `?` to the fold button). It never drops to the page (WCAG 2.4.3).
- **The screen itself.** It renders in a shadow root and stays fully interactive: buttons, multi-screen navigation with a back stack, form state, scroll position per screen.

`canvas.html` is a working example as it stands (the "Trail log" demo), so you can open it directly to see every feature.

## Files

| File | What it is |
| --- | --- |
| `canvas.html` | The harness: styles, runtime, and three marked regions (`HEAD`, `CONFIG`, `SCREEN`) holding the demo. |
| `build.mjs` | Puts a skill's config, presets and screen into those regions and writes one page. Node 18+, no dependencies. |
| `build.test.mjs` | Tests for the build warnings. Run `node --test shared/canvas/build.test.mjs`. |

## How a skill uses it

1. **Presets.** Each platform skill keeps its presets as a `json` block in `skills/<name>/references/presets.md`. (The mobile skill's file is the model to follow.)
2. **Screen.** Write the design to a working folder as `screen.html`, following the [screen contract](#screen-contract).
3. **Config (optional).** Write `config.json` with anything specific to this design: `title`, `states`, `initialPreset`, and so on. It is merged over the presets, and its keys win.
4. **Build:**

   ```sh
   node <plugin>/shared/canvas/build.mjs \
     --presets <plugin>/skills/mobile/references/presets.md \
     --config config.json --screen screen.html --title "Checkout" --out index.html
   ```

   `<plugin>` is the plugin's root folder: `${CLAUDE_PLUGIN_ROOT}` inside a skill. The build fails, with a list of problems, on a broken config. It warns about screen code that won't work in an artifact or that defeats the review toggles (see [Limits](#limits-inside-an-artifact)).
5. **Publish.** Publish `index.html` as an artifact: `publish_files` with `as: "index.html"`, a title and an icon, and the capabilities `{ "db": {} }` so an editor's notes are saved where Claude can read them. Anyone who should comment needs to be an Editor on the artifact. Without `db`, or where artifacts have no capabilities, the canvas works the same and notes stay in the viewer's browser. For small follow-up changes, use `edit_version` against the published page. Rebuild and republish when the screen changes a lot.

`--head head.html` injects extra `<head>` content, such as a Google Fonts `<link>`. `--presets` also accepts a plain `.json` file.

`--blueprint blueprint.json`, in place of `--screen`, builds a greybox from a section map (see [shared/blueprint](../blueprint/README.md)). The page is titled `Blueprint · <title>` and shows a Blueprint label in a slim bar at the top, so nobody takes it for the final design.

### Concepts side by side

For the explore stage and section options ([shared/explore](../explore/README.md)), pass `--concepts concepts.json` in place of `--screen`. The file lists 2 to 5 concepts, each `{ id, label, position, screen }`, with `screen` relative to the file, plus an optional `section` for section options. A concept can name a `blueprint` in place of `screen`, which makes it a greybox; then every concept in the file does. Each concept's screen follows the same [screen contract](#screen-contract) and is written as if it were alone: the build gives each template its own id and runs each script in its own scope, so names can't collide, and keeps each one's `ultrahandSetup` for that concept.

- **Compare view.** The page opens with every concept at the same preset: in a row, or in a scrolling column when a row would make each frame under 200px wide on screen and one at a time would be much larger. Size, rotation, scheme, text size and state apply to all of them. Each frame is labelled with its letter and label on one line that never grows: a long label ends in an ellipsis, and the label's tooltip gives the whole label and the position. In the column a frame scrolled part way up keeps its label at the top of the stage until the frame has gone by (in comment mode a press on it goes to the screen under it, and the keyboard outline scrolls clear of it). The same holds sideways: a frame panned part way off the stage's left keeps its label at the stage's left edge over the part still in view, until the frame's right edge pushes it off; a frame under 120px wide shows only the letter, with the rest in the label's tooltip.
- **Choosing a concept.** There is no bar above the stage: the dock's screen picker chooses. Its button shows the selected concept's letter and screen ("A Today"), or "Compare" in the compare view ("Compare · Today" when every concept shows a screen of that name), and it shows even when each concept has one screen. Its panel is one list: Compare all, then each concept's letter and label (its position in the row's tooltip) with that concept's screens indented under it, so every screen of every concept is in view at once. Choosing a concept shows it on its own on the screen it was on; choosing a screen shows that concept on that screen; Compare all goes back to all of them. The filter matches a concept's letter and label together with each screen's name, so a concept's name finds all of its screens; with text typed, Enter opens the marked row, the first match in the concept on show if it has one. The Blueprint tag takes Tab focus, which shows its tooltip. Selecting a frame's label also shows that concept on its own. A screen reader hears the compare view come and go. With `section` set, the picker and notes say "Option", and the Compare row reads "Compare options for <section>".
- **Selection.** One concept is selected at a time (a bar under its label in the compare view). The screen picker's button (which starts with the concept's letter), the comment layer and `window.ultrahandCanvas` follow it; clicking or focusing inside another frame selects that one. In Comment mode, a press on another frame selects it and drops the pin or starts the area there in the same press (on touch, a tap selects it and drops the pin, and a swipe scrolls the stage), and an open comment box is saved and closed first. Turning Comment on (the button or `C`) selects the concept whose frame shows most on the stage, so the comments, and from the keyboard the outline, start on the one in view rather than panning away to the selected one. The other concepts' pins show faintly on their frames; selecting one opens its note.
- **Notes** carry `concept` (its id) and `conceptLabel`; their `where` starts with the concept, such as "Pin · concept B “Search first” · screen Results", and the Notes panel groups them by concept and screen.
- **API.** Each concept's setup gets its own `canvas`: `$`, `root`, `viewport`, `screen`, `navigate`, `back`, `onNavigate` and `toast` work on that concept, and `canvas.concept` is its id. Size, scheme, text, state and notes are shared.

## Config

All fields are optional except `presets`.

| Field | Meaning |
| --- | --- |
| `title` | Shown in the window title bar and the page `<title>`, and in the page's (visually hidden) heading. |
| `platform` | Named, visually hidden, before the page heading. Defaults to `device`. |
| `device` | `mobile`, `tablet`, `desktop` or `web`. Picks the default frame: phone, tablet, window or none. |
| `frame` | Forces a default frame: `phone`, `tablet`, `window` or `none`. |
| `presets` | The Size picker's options. See [Preset fields](#preset-fields) below. |
| `extraChecks` | Presets for extra review passes, shown in a "Checks" group (for example `reflow` at 320×568). |
| `initialPreset` | The id of the preset to open with. Defaults to the first preset. |
| `limits` | `{ minWidth, minHeight, maxWidth, maxHeight }` for free resizing. The active preset's own size always fits. |
| `sizeClasses` | Overrides the breakpoints: `{ width: [{name, min}], height: [{name, min}] }`. |
| `states` | Screen states for the State picker, as strings (`"loading"`) or `{ id, label }`. |
| `initialState` | The state to open in. Defaults to the first state. |
| `initialScreen` | The `data-screen` id to open on. Defaults to the first screen. |
| `scheme` | Opens in `light` or `dark`. |
| `blueprint` | `true` marks the canvas as a blueprint: the Blueprint label shows in a slim bar at the top. `--blueprint` sets it. |
| `minTarget` | The tap-target minimum in CSS px for every preset. Without it, the minimum comes from each preset's platform. |

### Preset fields

| Field | Meaning |
| --- | --- |
| `id` | Required, and unique across `presets` and `extraChecks`. |
| `label` | Required in practice: the text on the button. |
| `width`, `height` | Required. The portrait or default size in CSS px (pt or dp). |
| `group` | The heading the button sits under, e.g. `Phone`. Presets without one sit in an unlabelled group; `extraChecks` default to `Checks`. |
| `frame` | Overrides the frame for this preset. |
| `platform` | `ios`, `android`, `web`, `macos`, `windows`… Sets `data-platform` on the screen. `android` raises the tap-target minimum to 48 and draws an Android status bar (time on the left; wifi, signal and an upright battery on the right); any other value draws the iOS one. |
| `safeArea` | `{ top, right, bottom, left }`, plus `landscapeSide` and `landscapeBottom` for the rotated phone (the notch side and the home-indicator inset). |
| `landscapeSafeArea` | The full landscape insets, if the two shorthands above aren't enough. |
| `statusBar`, `homeIndicator` | Show or hide the drawn status bar and home indicator. Both default to on when the matching inset is above 0. |
| `radius` | The screen corner radius. |
| `window` | Window chrome for `frame: "window"`: `mac`, `windows` or `plain`. |
| `split` | Split view: `{ width, height?, divider?, side?, snaps?, minWidth?, minOther? }`. `width` is the whole device and must be larger than the preset `width`, which is the app's share. Drag the divider, or focus it and use the arrow keys to step between `snaps`. `side` is `leading` or `trailing`. |
| `windowControls` | The iPadOS window controls, drawn over the app's top-leading corner in the toolbar row below the status bar. `true`, `false`, or `{ width, height }` for the area they take (default 96 × 44). Defaults to on for a `tablet` frame with `platform: "ios"` and a `split`, because iPadOS 26 shows them in a window but not full screen. |
| `minTarget` | The tap-target minimum for this preset. |

### Default size classes

These are the window size classes from Material 3, measured on the screen (the app's pane in split view), not on the device.

| Axis | compact | medium | expanded | large | extra-large |
| --- | --- | --- | --- | --- | --- |
| Width | < 600 | 600–839 | 840–1199 | 1200–1599 | ≥ 1600 |
| Height | < 480 | 480–899 | ≥ 900 | | |

Apple's size classes are coarser: compact or regular on each axis, and fixed per device and multitasking state rather than set by breakpoints. A skill that wants them passes `sizeClasses`, for example `{ "width": [{"name":"compact","min":0},{"name":"regular","min":600}] }`. Choose the threshold to match the devices the skill covers.

## Screen contract

`screen.html` holds one `<template id="uh-screen">`, plus an optional plain `<script>` placed after it:

```html
<template id="uh-screen">
  <style>
    :host { color-scheme: light dark; }
    .list { display: grid; gap: 0.5rem; }
    @container screen (width >= 600px) { .list { grid-template-columns: 1fr 1fr; } }
  </style>

  <section data-screen="inbox" data-title="Inbox">
    <ul class="list" data-show-state="default">…</ul>
    <p data-show-state="empty">No messages yet.</p>
    <button data-nav="compose">New message</button>
  </section>

  <section data-screen="compose" data-title="Compose">
    <button data-nav-back>Cancel</button>
    <form id="compose-form">…</form>
  </section>
</template>

<script>
window.ultrahandSetup = function (canvas) {
  canvas.$('#compose-form').addEventListener('submit', function (e) {
    e.preventDefault();
    canvas.toast('Sent');
    canvas.back();
  });
};
</script>
```

Scripts inside the template don't run. Put behaviour in `window.ultrahandSetup`, which receives the canvas API once the screen is mounted. Press listeners (`pointerdown`, `mousedown`, `touchstart`, `click`, `dblclick`, `auxclick`, `contextmenu`) and `focusin` listeners that the screen adds to `document` or `window` don't hear events that start in the comment controls (Comment, Notes and its panel, the comment layer and box, the hint, `?` and its Help panel, and tooltips), and the screen hears no `focusout` or `blur` when focus moves from it to them. So a menu or dialog that closes on a press outside it or when focus leaves stays open while it is commented on. The rest of the dock and the stage still count as outside. A native `<dialog closedby="any">` or `popover="auto"` is closed by the browser itself, so draw light-dismiss layers with script.

### Hover popups

Press `C` while a hover popup shows and it stays open to be commented on. While comment mode is on, the screen hears no pointer or mouse `out` or `leave` event, its `document` and `window` listeners hear no hover or move event, and what was under the pointer keeps its `:hover` styles: the canvas adds `[data-uh-hover]` beside each `:hover` in the screen's stylesheets. A tooltip with `pointer-events: none` can be pinned too. When comment mode ends, or the screen changes, the screen hears the leaves it missed, so the popup closes unless the pointer is still on it. Clicking Comment means moving the pointer off the popup first, so only `C` can hold one.

### Anchors

Give every screen, section and member a stable `data-uh` anchor, so the design and the code share names:

| Element | Marker | Anchor |
| --- | --- | --- |
| Screen | `data-screen` | `data-uh="inbox"` (the screen id in lowercase with dashes) |
| Section | `data-section="Message list"` | `data-uh="inbox.message-list"` (screen, then the section name in lowercase with dashes) |
| Member | `data-member="button"` (its kind) | `data-uh="inbox.message-list.archive-all"` (then the member's id, else its words, else its kind) |

Anchors are plain lowercase text and unique on a screen. Name them by the [handoff anchor rule](../handoff/README.md#anchors), so the design matches its spec: a member is named by its blueprint `id`, else the first five words of its text (its label first for a field, toggle or stat), else its kind, with `-2` on a second of the same name in a section. Nav items and list rows take a part anchor (`inbox.tabs.nav.settings`, `inbox.message-list.list.row`). A section that is drawn twice for different sizes (a side rail that collapses to a bar) keeps the same anchor on both copies, and only one shows at a time. Anchors add no visible UI.

`build.mjs` warns, and still builds, for each `data-screen`, `data-section` or `data-member` tag with no `data-uh`, naming the first few. A blueprint's greybox is generated with all of them.

### Layout

- The screen lives in a shadow root on a viewport with `container: screen / size`. Respond to its size with `@container screen (width >= …)` and with `cqw`/`cqh` units. `@media` size queries and `vw`/`vh` see the whole artifact window, not the screen.
- **Size text in `rem`.** The Text 200% toggle doubles the root font size, so only `rem` text scales with it. The canvas chrome uses px, so it stays the same size.
- **Size controls in px, text in `rem`.** Give hit areas, icons and gutters px sizes so 200% text grows the words, not the controls, and let rows wrap instead of truncating.
- **Breakpoints:** keep window-class breakpoints (600, 840, 1200) in px. Write content-fit breakpoints (which table columns show, labels beside or above fields) in `rem`, such as `@container screen (width < 52.5rem)`, so they also fire at 200% text.
- **Safe areas:** pad edges with `var(--uh-safe-top|right|bottom|left)`. These follow the preset and its rotation. Where the preset draws iPad window controls, `--uh-window-controls-width` and `--uh-window-controls-height` give the area they take below the top inset (both `0px` otherwise): indent the leading items of the first toolbar row by the width, such as `padding-inline-start: max(16px, var(--uh-window-controls-width))`, rather than pushing the whole toolbar down. `:host` sits outside the viewport that defines them, so declare tokens that use `--uh-safe-*` or `cqw`/`cqh` on `[data-screen]`, not on `:host`.
- **Scrolling:** each `[data-screen]` is its own scroll container. With a sticky header or bottom bar, set `scroll-padding-top`/`scroll-padding-bottom` on it so focused controls scroll clear of the bar (WCAG 2.4.11). At short heights or 200% text, let sticky bars go static so they never cover most of the screen. Stack all bottom-fixed parts (tab bar, FAB, snackbar) in one container so they can't overlap. WebKit (Safari and iPhone browsers) places `position: sticky` bottom and right edges wrong inside a scaled frame; the canvas corrects for it, so write sticky bars as usual.
- **Color:** use `light-dark(light, dark)` or the system colors (`Canvas`, `CanvasText`). The Light/Dark toggle sets `color-scheme` on the viewport, so both follow it. The viewport also carries `data-scheme="light|dark"` for selectors. Don't use `prefers-color-scheme`, which follows the viewer's OS instead of the toggle.
- **Viewport attributes for selectors:** `data-width-class`, `data-height-class`, `data-orientation`, `data-frame`, `data-platform`, `data-scheme`, `data-state`, `data-text-scale`, and `data-window-controls` while the iPad window controls show.

### Behaviour

- **Navigation.**
  - Each `[data-screen]` section is one screen, and `data-title` names it in the screen picker. A title is the screen's name only ("Today", "Moving a widget"): it is what the dock's button shows, so a description or a concept's position never goes after it. " · " in a title starts a group (below).
  - **Screen picker.** With two or more screens, the dock shows a "Group › Screen" button (just the screen when there are no groups); `G` opens it too. It opens a two-pane list: a filter at the top that highlights what matches, the groups with their screen counts on the left, and the group's screens on the right, the current one ticked. `↑` `↓` move in a pane, `←` `→` switch panes, `Space` or `Enter` goes to the screen, and typing goes to the filter. With no groups it is one list. It is sized to its content, with no footer. When the filter matches nothing, the groups pane hides and one message spans the panel, with a Clear the filter button. `[` and `]` step to the previous and next screen and a screen reader hears "Saved, 2 of 3" on every step; `[` and `]` typed with Option or AltGr count too. Stepping keeps focus on the control, even when the screen moves focus to its heading. With one screen the button is hidden, except on an explore page. On an explore page it chooses the concept as well ([Concepts side by side](#concepts-side-by-side)), and under 640px it keeps the concept's letter and a short screen name instead of an icon.
  - **Groups.** A screen's group is its `data-group`, or else its title up to the first " · " ("Goal · Waves" is in Goal, listed as "Waves"); a title without one joins the group it names ("Goals" joins Goal). Screens alone in their group go under Other, at the end. Once any screen sets `data-group`, the titles aren't read for groups. Groups show at any count, as soon as two exist. `[` and `]` keep the order the screens are written in, so a dialog under Other still comes right after the screen it opens over. Keep a page to about 12 screens: a long list is slow to scan, and a whole-app redesign reviews better as a page per group.
  - `data-nav="id"` pushes a screen onto the back stack. Add `data-nav-replace` for tabs, so they don't grow the stack.
  - `data-nav-back` pops.
  - Scroll position is kept per screen. The canvas doesn't set `aria-current` for you, so mark the selected tab yourself in `onNavigate`.
- **Cell states.** A page that shows one thing in several states at once (a parts sheet) marks each cell with `data-note-state="<state id>"` and `data-note-state-label="<label>"`. A comment pinned inside a cell records that state (`cellState`) and its label in `where`, in place of the State picker's.
- **States.** An element with `data-show-state="loading empty"` shows only in those states. Declare the states in the config's `states` field. Retry buttons and the like can call `canvas.setState('loading')`.
- **Tap targets.** Elements that match `button, a[href], input, select, textarea, summary, label[for], [role=button|link|tab|switch|checkbox|radio|menuitem|slider]`, a focusable `[role=separator]` (a pane divider), `[data-nav], [data-nav-back]` are measured. The readout checks size only: a control that is hidden at some size isn't flagged, so check that every command is still reachable yourself. Add `data-uh-ignore-target` to inline links in running text, which WCAG 2.5.8 exempts. A `label[for]` beside its own field is counted too, but under 2.5.8's equivalent-control exception it passes when the field itself is big enough, so judge those flags rather than counting them. Call `canvas.refresh()` after opening a sheet or menu, so the count updates.
- **Forms** must call `preventDefault()`. A real submit would navigate the artifact away.
- **Scripted keyboard checks:** Tab from the page passes the frame's Width and Height grips before it reaches the screen, then the dock after it (8 stops at full width: the preset group, Rotate, the screen picker, Zoom, Preview, Comment, Notes and `?`; one fewer with one screen, or below 700px when Rotate can't turn the frame; 6 below 640px, where one button holds the presets, Rotate and `?`; one more while the problems button shows). Focus a control inside the screen first. Inside the shadow root, use `canvas.root.elementFromPoint(x, y)`; `document.elementFromPoint` returns the host.
- **Shortcuts.** Key events on `canvas.root` arrive only while focus is inside the screen. For app-wide shortcuts, also listen on `document` and skip events from text fields and the canvas dock and panels, or move focus into the screen on load.

### API (`canvas`, also `window.ultrahandCanvas`)

| Member | Use |
| --- | --- |
| `$(sel)`, `$$(sel)` | Query inside the screen. |
| `root`, `viewport` | The shadow root and the element that holds the screen. |
| `size` | `{ width, height, widthClass, heightClass, orientation, preset, resized, frame, split, scheme, platform, textScale, state, safeArea, windowControls }`. `windowControls` is `{ top, left, width, height }` in screen px, or `null` when none are drawn. |
| `onResize(fn)` | Called now and on every size change. Returns an unsubscribe function. Change callbacks run on the next animation frame, so after `usePreset` or `setSize` wait two frames before reading the layout. |
| `screen`, `navigate(id, {replace})`, `back()`, `onNavigate(fn)` | Navigation. `fn` gets `{ screen, from, depth }`. |
| `state`, `setState(id)`, `onState(fn)` | Screen states. `onState` is called now and on every change. |
| `setSize(w, h)`, `usePreset(id)`, `setScheme('light'\|'dark')`, `setTextScale(n)` | Drive the canvas, for example to open on the case under review. |
| `setStatusBar('light'\|'dark'\|'hidden'\|'auto')` | The status-bar glyph color over a full-bleed header. |
| `toast(text, ms)` | Text-only feedback in place of `alert()`. It has no action, so build an Undo snackbar in the screen when one is needed. |
| `refresh()` | Re-measure tap targets and re-place comment pins after a DOM change. |
| `notes`, `notesText()` | The viewer's notes as data, and as text (each note's `where` and its words). |

Errors in setup or handlers show in a banner ("Canvas problem", or "Canvas problems (3)") at the top of the page, above the canvas, instead of failing silently. Dismiss collapses it to a "⚠ 1" button in the dock (named "1 problem"), which brings it back. A config that doesn't parse shows only the banner, since nothing else would be right.

### Dock and panels, for scripted checks

The dock and its panels live in the page document, outside the shadow root, so a review script can drive it directly:

| Element | Does |
| --- | --- |
| `#uh-dock` | The dock. Each pill sets `aria-expanded` and opens its panel above it; open the panel before driving what's inside. |
| `#uh-readout`, `#uh-size-name`, `#uh-size`, `#uh-class` | The readout: the preset name (with "· resized" or "· rotated"), "W × H" and the size classes. Read-only. |
| `#uh-presets` | The preset group: one button per preset group, with `data-pgroup` and `aria-pressed`. A group of several has `aria-haspopup` and opens `#uh-group-pop` (`#uh-group-list`, `role="radio"` items). Prefer `usePreset` and `setSize`. |
| `#uh-size-btn`, `#uh-size-pop` | Below 640px, the button that holds the presets, and its panel: every preset (`#uh-size-list`), then `#uh-size-rotate` and `#uh-size-help`. |
| `#uh-nav-btn`, `#uh-nav-pop` | The screen picker's button (hidden with one screen) and panel: the filter `#uh-nav-q`, the groups `#uh-nav-groups` and the screens `#uh-nav` (both `role="listbox"`). Prefer `navigate`. |
| `#uh-zoom-btn`, `#uh-zoom-pop` | The Zoom pill and its panel. |
| `#uh-preview-btn`, `#uh-preview-menu` | The Preview pill and its panel: `#uh-states` (the State radios; prefer `setState`), `[data-scheme]`, `[data-text]`, `#uh-targets` and `#uh-preview-reset`. |
| `#uh-targets` | Toggles the tap-target overlay. `aria-pressed` gives its state. |
| `#uh-targets-result` | The overlay's result, e.g. "3 targets under 44px" or "all ≥ 44px". Hidden while the overlay is off. A status region. `#uh-targets-echo` is an `aria-hidden` copy shown beside the switch in the Preview panel. |
| `#uh-flag` | Size limits hit, e.g. "at min width 640". Empty when the size is within limits. |
| `#uh-rotate` | Swaps orientation. For windows and bare frames it has `aria-disabled="true"` and says why in its tooltip; below 700px it is then hidden. |
| `#uh-zoom-out`, `#uh-zoom`, `#uh-zoom-in`, `[data-zoom="fit"]`, `[data-zoom="1"]` | A step out, the current zoom (text such as "71%", `aria-hidden`), a step in, zoom to fit, and 100%. At 10% or 400% the step button has `aria-disabled="true"` and ignores clicks. |
| `#uh-zoom-live` | A polite live region that says "Zoom 75%" half a second after the zoom stops changing. |
| `#uh-help-btn`, `#uh-keys` | The `?` button and the Help panel it opens: the shortcuts and the canvas colors. |
| `#uh-bp` | The Blueprint tag, first in the readout, with "not the final look" and what to comment on in its tooltip. Shown only when `blueprint` is set. |
| `#uh-error`, `#uh-error-dismiss`, `#uh-problems` | The problem banner, its Dismiss button, and the dock button that reopens it. |
| `[data-edge]` | The frame's resize strips; the `e`, `s` and `divider` ones are focusable sliders. |
| `#uh-theme` | The canvas's own colors, inside `#uh-keys`: `[data-theme-v]` radios `auto`, `light` and `dark`. |
| `[data-scheme]`, `[data-text]` | The Light/Dark and Text Normal/Large radios, in the Preview panel. Prefer `setScheme` and `setTextScale`. |
| `#uh-comment`, `#uh-notes`, `#uh-composer` | Comment mode's toggle (`aria-pressed`), the layer over the screen that holds the pins (`.uh-pin`) and areas (`.uh-region`), and the comment box. For a viewer who isn't an editor, `#uh-comment` has `data-locked` and `aria-haspopup` in place of `aria-pressed`, and opens the Notes panel. |
| `#uh-notes-btn`, `#uh-notes-pop` | The Notes panel: a header with the count of open notes, `#uh-notes-access` (shown to a viewer who isn't an editor: ask for editor access), `#uh-notes-show` (the Show addressed switch, `aria-pressed`, shown once a note is addressed), `#uh-note-screen` (a note about the whole screen) and `#uh-notes-clear`; `#uh-notes-undo` takes back the last delete or clear; the scrolling list `#uh-note-scroll`, with a delete button on each row; a footer, `#uh-notes-foot`, with `#uh-notes-where`, which says where the notes are, and `#uh-notes-save` (Save now). |

There is no on-screen keyboard. To check a keyboard-up layout, shrink the height with `setSize(width, height - 300)`, or use the platform's `keyboard-up` extra check where it has one.

## Used by beedle

[beedle](https://github.com/mrgnhnt96/beedle)'s `beedle preview` builds marketing-page previews on this canvas: it writes a screen and a config and runs the plugin's `build.mjs`. It depends on these parts:

- `<template id="uh-screen">`, the `uh-config` block and `window.ultrahandSetup`.
- `data-screen`, `data-nav`, `data-scheme`, the frame as a size container named `screen`, and `canvas.toast`.
- The config fields `title`, `platform`, `device`, `minTarget`, `presets`, `extraChecks`, `initialPreset` and `limits`, and the preset fields `frame`, `window` and `platform`.
- `build.mjs`'s `--config`, `--screen`, `--head`, `--title` and `--out` options.

Check with the owner before changing any of them. beedle looks for every one of them in the canvas and `build.mjs` before each build, and checks that the built page kept its config and screens; it stops with `PREVIEW BROKEN` (exit 3) when either check fails.

After any canvas change, build beedle's Spotter test site against this working copy, from a beedle checkout:

```sh
cargo run --manifest-path cli/Cargo.toml -- preview --dir tests/fixtures/spotter/site --ultrahand <this repo>
```

It prints "N pages in …" and exits 0 when the preview builds. Once a release is installed, `cargo test --manifest-path cli/Cargo.toml --test preview_cli` checks the installed plugin the same way. With no ultrahand plugin installed it fails; set `BEEDLE_SKIP_ULTRAHAND=1` to skip it on a machine without one.

## Limits inside an artifact

An artifact is one HTML file served with a strict Content Security Policy:

- Inline scripts and styles are fine, as are scripts from the allowed CDNs and stylesheets from Google Fonts.
- No `fetch` to other hosts, so keep sample data inline.
- Images only as `data:` or `blob:` URIs, or drawn in CSS or SVG.
- No iframes of other sites.
- No `alert`, `confirm` or `prompt`.
- `localStorage` may throw, so wrap it in `try`.
- The whole page must stay under 16 MiB.

`build.mjs` warns about the patterns it can detect.

## Research behind the defaults

- **Width and height classes:** Material Design 3, *Window size classes*, <https://m3.material.io/foundations/layout/applying-layout/window-size-classes>. Android Developers, *Use window size classes*, <https://developer.android.com/develop/ui/compose/layouts/adaptive/use-window-size-classes>.
- **Apple size classes and safe areas:** Apple Human Interface Guidelines, *Layout*, <https://developer.apple.com/design/human-interface-guidelines/layout>.
- **Split view:** Apple HIG, *Multitasking*, <https://developer.apple.com/design/human-interface-guidelines/multitasking>.
- **iPad window controls:** Apple HIG, *Windows* (window controls at the toolbar's leading edge), <https://developer.apple.com/design/human-interface-guidelines/windows>. Apple publishes no frame for them; UIKit only offers corner-adapted margin guides, which are zero full screen (Apple Developer Forums, *How to get the frame or insets of the new iPadOS 26 window control buttons*, <https://developer.apple.com/forums/thread/790994>). So the drawn size is a typical value, like the safe areas: override it with `windowControls: { width, height }`.
- **44pt minimum hit target:** Apple HIG, *Accessibility* ("a minimum tappable area of 44x44 pt"), <https://developer.apple.com/design/human-interface-guidelines/accessibility>.
- **48dp minimum touch target:** Android Accessibility Help, *Touch target size*, <https://support.google.com/accessibility/android/answer/7101858>.
- **Target size in WCAG:** W3C, *Understanding SC 2.5.8 Target Size (Minimum)*, AA, 24px with spacing and inline exceptions, <https://www.w3.org/WAI/WCAG22/Understanding/target-size-minimum.html>. W3C, *Understanding SC 2.5.5 Target Size (Enhanced)*, AAA, 44px, <https://www.w3.org/WAI/WCAG22/Understanding/target-size-enhanced.html>. The canvas defaults to the stricter platform minimums.
- **Dock composition:** the rules in [`shared/composition/principles.md`](../composition/principles.md). Apple HIG, *Toolbars* (group by function and frequency, at most three groups, overflow into a menu as the window narrows), <https://developer.apple.com/design/human-interface-guidelines/toolbars>. Nielsen Norman Group, *Progressive Disclosure* (rare settings such as the canvas colors go to a secondary place), <https://www.nngroup.com/articles/progressive-disclosure/>, and *Visual Hierarchy in UX* (one emphasis; if everything is contrasted, nothing stands out), <https://www.nngroup.com/articles/visual-hierarchy-ux-definition/>.
- **Grip keys:** W3C WAI-ARIA Authoring Practices, *Slider pattern* (arrows, Page Up/Down, Home/End), <https://www.w3.org/WAI/ARIA/apg/patterns/slider/>. The dock's panels follow the *Disclosure pattern*, <https://www.w3.org/WAI/ARIA/apg/patterns/disclosure/>.
- **Visible focus:** W3C, *Understanding SC 2.4.7 Focus Visible*, <https://www.w3.org/WAI/WCAG22/Understanding/focus-visible.html>, and *Understanding SC 2.4.13 Focus Appearance* (AAA: a 2px outline with 3:1 contrast), <https://www.w3.org/WAI/WCAG22/Understanding/focus-appearance.html>. Focus in a segmented group draws a 2px ring with a gap in the dock color, above its neighbours.
- **Shortcuts:** W3C, *Understanding SC 2.1.4 Character Key Shortcuts*, <https://www.w3.org/WAI/WCAG22/Understanding/character-key-shortcuts.html>. Zoom shortcuts all take Ctrl or ⌘; the single keys `?`, `C`, `[` and `]` are ignored in text fields and inside the screen, so it never takes a keystroke the design needs.
- **The Text 200% toggle:** W3C, *Understanding SC 1.4.4 Resize Text*, text resizable to 200% without loss of content or function, <https://www.w3.org/WAI/WCAG22/Understanding/resize-text.html>.
- **The 320px reflow check:** W3C, *Understanding SC 1.4.10 Reflow*, content usable at 320 CSS px wide without two-way scrolling, <https://www.w3.org/WAI/WCAG22/Understanding/reflow.html>.

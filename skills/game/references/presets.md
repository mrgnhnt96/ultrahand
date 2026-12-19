# Game canvas presets

Phones are **landscape first**: most games with a stick and buttons are held sideways, so
each phone preset is drawn that way and Rotate turns it upright. For a game played upright,
see [below](#a-game-played-upright). A computer game runs full screen or in a window. Sizes
are logical units (CSS px = pt = dp).

| Preset | Size (w × h) | Stands for |
| --- | --- | --- |
| `phone-short` | 667 × 375 | The smallest phone, with no cutout: the tightest for buttons |
| `phone-android` | 800 × 360 | A common Android phone, the lowest height |
| `phone` | 852 × 393 | A current iPhone. Opens first |
| `phone-large` | 932 × 430 | A large phone: thumbs reach less of it |
| `full-laptop` | 1366 × 768 | Full screen on a small laptop |
| `full-hd` | 1920 × 1080 | Full screen at 1080p, where the 18 px text minimum is measured [XAG-101] |
| `window` | 1280 × 720 | The game in a window |

Checks: `tablet` (a phone game also runs there, with more height and the thumbs
further apart), `ultrawide` (edge facts drift far from the middle: hold them in a centred
16:9 area) and `window-small` (the smallest window to support).

**Safe areas.** A sideways phone can be turned either way, so the cutout can be on the left
or the right. The presets inset **both** sides. Put controls and facts inside
`var(--uh-safe-left)` and `var(--uh-safe-right)`; the world itself runs to every edge. The
bottom inset is the home bar: no button there.

**Size text for both.** At full HD, 18 px is the minimum. Below 1080p, scale with the height
and never go under 11 px. `@container screen` with `cqh` does this:
`font-size: max(0.6875rem, 1.667cqh)`.

**Reach.** On a phone, buttons sit in the lower corners, within about 190 px of the side
edge. That's this skill's own number: test it in the hand.

Machine-readable form for the canvas (`build.mjs --presets` reads this block):

```json
{
  "device": "mobile",
  "platform": "game",
  "initialPreset": "phone",
  "limits": { "minWidth": 480, "minHeight": 320, "maxWidth": 2560, "maxHeight": 1440 },
  "presets": [
    { "id": "phone-short", "label": "Short phone · 667", "group": "Phone", "width": 667, "height": 375, "platform": "ios",
      "safeArea": { "top": 0, "right": 0, "bottom": 0, "left": 0 }, "landscapeSafeArea": { "top": 20, "right": 0, "bottom": 0, "left": 0 } },
    { "id": "phone-android", "label": "Android · 800", "group": "Phone", "width": 800, "height": 360, "platform": "android",
      "safeArea": { "top": 0, "right": 24, "bottom": 24, "left": 24 }, "landscapeSafeArea": { "top": 24, "right": 0, "bottom": 24, "left": 0 } },
    { "id": "phone", "label": "Phone · 852", "group": "Phone", "width": 852, "height": 393, "platform": "ios",
      "safeArea": { "top": 0, "right": 59, "bottom": 21, "left": 59 }, "landscapeSafeArea": { "top": 59, "right": 0, "bottom": 34, "left": 0 } },
    { "id": "phone-large", "label": "Large phone · 932", "group": "Phone", "width": 932, "height": 430, "platform": "ios",
      "safeArea": { "top": 0, "right": 59, "bottom": 21, "left": 59 }, "landscapeSafeArea": { "top": 59, "right": 0, "bottom": 34, "left": 0 } },
    { "id": "full-laptop", "label": "Laptop · 1366", "group": "Desktop", "width": 1366, "height": 768, "frame": "none", "platform": "windows", "minTarget": 24 },
    { "id": "full-hd", "label": "Full HD · 1920", "group": "Desktop", "width": 1920, "height": 1080, "frame": "none", "platform": "windows", "minTarget": 24 },
    { "id": "window", "label": "Window · 1280", "group": "Window", "width": 1280, "height": 720, "frame": "window", "window": "windows", "platform": "windows", "minTarget": 24 }
  ],
  "extraChecks": [
    { "id": "tablet", "label": "Tablet · 1180 × 820", "width": 1180, "height": 820, "frame": "tablet", "platform": "ios",
      "safeArea": { "top": 24, "right": 0, "bottom": 20, "left": 0 } },
    { "id": "ultrawide", "label": "Ultrawide · 2560 × 1080", "width": 2560, "height": 1080, "frame": "none", "platform": "windows", "minTarget": 24 },
    { "id": "window-small", "label": "Small window · 800 × 600", "width": 800, "height": 600, "frame": "window", "window": "windows", "platform": "windows", "minTarget": 24 }
  ]
}
```

`landscapeSafeArea` is the canvas's name for the insets after Rotate. These presets start
sideways, so here it holds the upright insets.

The canvas's tap-target count uses the platform minimum (44, 48 or 24), not this skill's
90 and 120 pt play buttons. Measure those yourself.

## Only one device, or other devices

`config.json` is merged over this file and its keys win. For a phone-only or computer-only
game, give `presets` with just those entries, and `extraChecks` to match.

## A game played upright

Use the mobile skill's [presets](../../mobile/references/presets.md) instead, which are
upright phones with their safe areas. Everything in [principles.md](principles.md) still
applies.

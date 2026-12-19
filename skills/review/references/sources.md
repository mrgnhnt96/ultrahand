# Sources

The citation keys used in [checklist.md](checklist.md) and [SKILL.md](../SKILL.md). Keys
with a `mobile:`, `tablet:`, `desktop:` or `game:` prefix are in that skill's own
`references/sources.md`.
The composition keys (`SEC-n`, `SCR-n`, `NNG-VH`, `NNG-PROX`, `NNG-REGION`, `NNG-SIM`,
`NNG-CLICK`, `NNG-GRID`, `NNG-MINIMAL`, `NNG-PD`) and their sources are in
[shared/composition/principles.md](../../../shared/composition/principles.md).
Sources were checked in November 2026.

## Review method

| Key | Source |
| --- | --- |
| NNG-HEURISTICS | Jakob Nielsen, *10 Usability Heuristics for User Interface Design*, Nielsen Norman Group, 1994, last reviewed January 2024. The heuristics are keyed NNG-H1 to NNG-H10 in the checklist. https://www.nngroup.com/articles/ten-usability-heuristics/ |
| NNG-SEVERITY | Jakob Nielsen, *Severity Ratings for Usability Problems*, Nielsen Norman Group, 1994 (frequency, impact, persistence; 0 to 4 scale, 4 = usability catastrophe, imperative to fix before release). https://www.nngroup.com/articles/how-to-rate-the-severity-of-usability-problems/ |
| NNG-HE | Kate Moran and Kelley Gordon, *How to Conduct a Heuristic Evaluation*, Nielsen Norman Group, 2023 (several evaluators, because one misses problems; two passes through the interface). https://www.nngroup.com/articles/how-to-conduct-a-heuristic-evaluation/ |
| NNG-CW | Kim Flaherty, *Evaluate Interface Learnability with Cognitive Walkthroughs*, Nielsen Norman Group, 2022 (the four questions asked at each step). https://www.nngroup.com/articles/cognitive-walkthroughs/ |
| WHARTON-94 | Cathleen Wharton, John Rieman, Clayton Lewis and Peter Polson, "The cognitive walkthrough method: A practitioner's guide", in Jakob Nielsen and Robert Mack (eds.), *Usability Inspection Methods*, Wiley, 1994. |
| NNG-FITTS | Raluca Budiu, *Fitts's Law and Its Applications in UX*, Nielsen Norman Group, 2022 (larger and closer targets are faster; labels widen targets; screen edges help pointers but not touch; context menus next to their item). https://www.nngroup.com/articles/fitts-law/ |

## Standards

All W3C, *Web Content Accessibility Guidelines (WCAG) 2.2*. Each key links to its
*Understanding* page. The levels are A or AA; this skill checks to AA.

| Key | Success criterion |
| --- | --- |
| WCAG22 | The standard. https://www.w3.org/TR/WCAG22/ |
| WCAG-LUM | Definitions of relative luminance and contrast ratio. https://www.w3.org/TR/WCAG22/#dfn-relative-luminance |
| WCAG-1.1.1 | Non-text Content (A). https://www.w3.org/WAI/WCAG22/Understanding/non-text-content.html |
| WCAG-1.3.1 | Info and Relationships (A). https://www.w3.org/WAI/WCAG22/Understanding/info-and-relationships.html |
| WCAG-1.3.4 | Orientation (AA). https://www.w3.org/WAI/WCAG22/Understanding/orientation.html |
| WCAG-1.3.5 | Identify Input Purpose (AA). https://www.w3.org/WAI/WCAG22/Understanding/identify-input-purpose.html |
| WCAG-1.4.1 | Use of Color (A). https://www.w3.org/WAI/WCAG22/Understanding/use-of-color.html |
| WCAG-1.4.3 | Contrast (Minimum) (AA): 4.5:1, or 3:1 for large text. https://www.w3.org/WAI/WCAG22/Understanding/contrast-minimum.html |
| WCAG-1.4.4 | Resize Text (AA): 200% without loss of content or function. https://www.w3.org/WAI/WCAG22/Understanding/resize-text.html |
| WCAG-1.4.10 | Reflow (AA): 320 CSS px wide without two-way scrolling. https://www.w3.org/WAI/WCAG22/Understanding/reflow.html |
| WCAG-1.4.11 | Non-text Contrast (AA): 3:1 for UI components and graphics. https://www.w3.org/WAI/WCAG22/Understanding/non-text-contrast.html |
| WCAG-1.4.12 | Text Spacing (AA). https://www.w3.org/WAI/WCAG22/Understanding/text-spacing.html |
| WCAG-1.4.13 | Content on Hover or Focus (AA). https://www.w3.org/WAI/WCAG22/Understanding/content-on-hover-or-focus.html |
| WCAG-2.1.1 | Keyboard (A). https://www.w3.org/WAI/WCAG22/Understanding/keyboard.html |
| WCAG-2.1.2 | No Keyboard Trap (A). https://www.w3.org/WAI/WCAG22/Understanding/no-keyboard-trap.html |
| WCAG-2.2.1 | Timing Adjustable (A): a time limit can be turned off, adjusted or extended. https://www.w3.org/WAI/WCAG22/Understanding/timing-adjustable.html |
| WCAG-2.4.1 | Bypass Blocks (A). https://www.w3.org/WAI/WCAG22/Understanding/bypass-blocks.html |
| WCAG-2.4.2 | Page Titled (A). https://www.w3.org/WAI/WCAG22/Understanding/page-titled.html |
| WCAG-2.4.3 | Focus Order (A). https://www.w3.org/WAI/WCAG22/Understanding/focus-order.html |
| WCAG-2.4.6 | Headings and Labels (AA). https://www.w3.org/WAI/WCAG22/Understanding/headings-and-labels.html |
| WCAG-2.4.7 | Focus Visible (AA). https://www.w3.org/WAI/WCAG22/Understanding/focus-visible.html |
| WCAG-2.4.11 | Focus Not Obscured (Minimum) (AA, new in 2.2). https://www.w3.org/WAI/WCAG22/Understanding/focus-not-obscured-minimum.html |
| WCAG-2.5.1 | Pointer Gestures (A). https://www.w3.org/WAI/WCAG22/Understanding/pointer-gestures.html |
| WCAG-2.5.3 | Label in Name (A). https://www.w3.org/WAI/WCAG22/Understanding/label-in-name.html |
| WCAG-2.5.7 | Dragging Movements (AA, new in 2.2). https://www.w3.org/WAI/WCAG22/Understanding/dragging-movements.html |
| WCAG-2.5.8 | Target Size (Minimum) (AA, new in 2.2): 24 × 24 CSS px, or enough spacing. https://www.w3.org/WAI/WCAG22/Understanding/target-size-minimum.html |
| WCAG-3.2.1 | On Focus (A). https://www.w3.org/WAI/WCAG22/Understanding/on-focus.html |
| WCAG-3.2.2 | On Input (A). https://www.w3.org/WAI/WCAG22/Understanding/on-input.html |
| WCAG-3.2.6 | Consistent Help (A, new in 2.2). https://www.w3.org/WAI/WCAG22/Understanding/consistent-help.html |
| WCAG-3.3.1 | Error Identification (A). https://www.w3.org/WAI/WCAG22/Understanding/error-identification.html |
| WCAG-3.3.2 | Labels or Instructions (A). https://www.w3.org/WAI/WCAG22/Understanding/labels-or-instructions.html |
| WCAG-3.3.3 | Error Suggestion (AA). https://www.w3.org/WAI/WCAG22/Understanding/error-suggestion.html |
| WCAG-3.3.7 | Redundant Entry (A, new in 2.2). https://www.w3.org/WAI/WCAG22/Understanding/redundant-entry.html |
| WCAG-3.3.8 | Accessible Authentication (Minimum) (AA, new in 2.2). https://www.w3.org/WAI/WCAG22/Understanding/accessible-authentication-minimum.html |
| WCAG-4.1.2 | Name, Role, Value (A). https://www.w3.org/WAI/WCAG22/Understanding/name-role-value.html |
| WCAG-4.1.3 | Status Messages (AA). https://www.w3.org/WAI/WCAG22/Understanding/status-messages.html |

4.1.1 Parsing is obsolete in WCAG 2.2 and isn't checked.

## Desktop platforms

| Key | Source |
| --- | --- |
| HIG-MACOS | Apple, *HIG: Designing for macOS* (large displays: more content, fewer nested levels, less modality; resizable windows and full screen; every command in the menu bar; keyboard shortcuts; precise pointer). https://developer.apple.com/design/human-interface-guidelines/designing-for-macos |
| MS-KBD | Microsoft, *Keyboard interactions*, Windows apps, updated September 2026 (logical tab order, initial focus never on a destructive action, arrow keys inside groups, Esc cancels transient UI, F6 between panes, accelerators and access keys, common shortcuts). https://learn.microsoft.com/en-us/windows/apps/develop/input/keyboard-interactions |

## Controls, scrolling and panning

| Key | Source |
| --- | --- |
| HIG-SEGMENTED | Apple, *HIG: Segmented controls* ("Limit the number of segments in a control. Too many segments can be hard to parse and time-consuming to navigate. Aim for no more than about five to seven segments in a wide interface and no more than about five segments on iPhone"). https://developer.apple.com/design/human-interface-guidelines/segmented-controls |
| AND-SEGMENTED | Android Developers, *Segmented button* (Compose, Material 3): a multi-select segmented button holds two to five items; for more, use chips. https://developer.android.com/develop/ui/compose/components/segmented-button |
| NNG-LISTBOX | Anna Kaley, *Listboxes vs. Dropdown Lists*, Nielsen Norman Group, 2020 (radio buttons for small sets of about five or fewer; with many options a listbox, or a dropdown where space is limited). https://www.nngroup.com/articles/listbox-dropdown/ |
| NNG-DROPDOWN | Angie Li, *Dropdowns: Design Guidelines*, Nielsen Norman Group, 2017 (a dropdown hides its options; very long ones that scroll can't be scanned at a glance; don't use one where typing is faster). https://www.nngroup.com/articles/drop-down-menus/ |
| HIG-SCROLL | Apple, *HIG: Scroll views* ("Avoid putting a scroll view inside another scroll view with the same orientation"; support the default scrolling gestures and keyboard shortcuts, which people expect to work everywhere; set maximum and minimum zoom scales). https://developer.apple.com/design/human-interface-guidelines/scroll-views |
| APG-SLIDER | W3C WAI, *ARIA Authoring Practices Guide: Slider Pattern* (role `slider`; Right/Up and Left/Down change the value by one step, Home and End go to the first and last allowed value, Page Up and Page Down optionally by a larger step; `aria-valuenow`, `aria-valuemin`, `aria-valuemax`, `aria-valuetext` when the number alone isn't clear, `aria-orientation="vertical"` for a vertical slider; a label from `aria-labelledby` or `aria-label`). https://www.w3.org/WAI/ARIA/apg/patterns/slider/ |
| APG-SPLITTER | W3C WAI, *ARIA Authoring Practices Guide: Window Splitter Pattern* (a focusable `separator` with `aria-valuenow`, `aria-valuemin` and `aria-valuemax`, usually 0 to 100, and `aria-controls` naming the primary pane; arrow keys move a variable splitter; Enter collapses the primary pane and restores it; optionally Home and End for its smallest and largest size, and F6 to cycle panes). https://www.w3.org/WAI/ARIA/apg/patterns/windowsplitter/ |
| MDN-OVERSCROLL | MDN, *overscroll-behavior* (scroll chaining: at a scroller's boundary the scroll passes to the one beneath; `contain` stops it, for dialogs and overlays whose background shouldn't move). Specified in W3C, *CSS Overscroll Behavior Module Level 1*. https://developer.mozilla.org/en-US/docs/Web/CSS/overscroll-behavior |

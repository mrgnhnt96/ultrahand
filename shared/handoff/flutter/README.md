# Measuring a Flutter build

`uh_measure.dart` measures a Flutter screen inside a widget test and writes the files
`diff.mjs --measured` checks against `design/<flow>/spec.json`. `diff.mjs --flutter <app>`
writes that widget test, runs it and diffs the result in one command (see "Check a Flutter
app" in [../README.md](../README.md)); the steps below do the same by hand.

- `inspect-<name>.json`: every piece of text on screen, with its anchor, colours and type.
- `anchors-<name>.json`: every anchor, in reading order, with its box, words and whether it stays put.

It needs only `flutter_test`: no device, emulator or Flutter web build.

## Use it

1. Give each section and member the spec's anchor as a semantics identifier:
   `Semantics(identifier: 'lists.your-lists.new-list', child: ...)`, or `SliverSemantics` around a sliver.
2. Copy `uh_measure.dart` into the app's `test/` folder.
3. In a widget test, set the preset's size and the scheme, pump the screen, let it settle, then measure.
   Name each run `<screen>.<preset>[.<state>][.dark]`:

   ```dart
   testWidgets('lists.small.dark', (tester) async {
     tester.view.physicalSize = const Size(360, 800);
     tester.view.devicePixelRatio = 1;
     addTearDown(tester.view.reset);
     await tester.pumpWidget(const MyApp(themeMode: ThemeMode.dark));
     await tester.pumpAndSettle();
     await uhMeasure(tester, 'lists.small.dark');
   });
   ```

4. Run the tests with the output folder set, then check that folder:

   ```sh
   UH_MEASURE_OUT=build/uh_measure flutter test test/measure_test.dart
   node shared/handoff/diff.mjs --spec design/<flow>/spec.json --measured build/uh_measure --tokens <tokens.json>
   ```

   Without `UH_MEASURE_OUT` (or the `out:` argument), the files go to `build/uh_measure`.

## What it reads

| Spec check | Measured from |
|---|---|
| Order | Semantics traversal order, the order a screen reader reads |
| Words | Shown text under the anchor. Icons don't count. A text field gives its label and value, and its hint as the placeholder |
| Accessible name | The semantics label of the anchor, or of the first node below it |
| Nav items | A `NavigationRailDestination` or `BottomNavigationBarItem` isn't a widget, so an anchor on its icon takes its words and box from the whole destination |
| Colours | The text colour blended over the fills behind it (`ColoredBox`, `DecoratedBox`, `Material`) |
| Type | The text style's size, weight, family and line height (`height × fontSize`) |
| Sticky | Not inside a vertical scroll view, or inside a pinned sliver (`PinnedHeaderSliver`, `SliverAppBar(pinned: true)`) |
| Rendered | On stage, with a size, and not under zero opacity. Off screen still counts as rendered, as on the web |

Lazy lists only build what's near the screen, so `uhMeasure` scrolls each scrollable to its end,
measures again at each step, and puts the scroll offsets back. Anchors and text found on the way
are added at their place in the order, with boxes as they'd be at the starting offset.

## Limits

- Widget tests draw text in the Ahem test font, so text boxes are sized by that font. The family
  reported is the one the style asks for.
- Measure once the screen has settled: mid-animation sizes and colours are measured as they are.
- Only text and anchors on stage are measured: a route under an opaque one, or an `Offstage` child, isn't.

## Its test

`fixtures/sample_app` is a small app built to `fixtures/sample_app/spec.json` with one planted
mistake: the header title is bold where its type token says medium. Run
`node --test shared/handoff/flutter/measure.test.mjs`: it runs the app's widget test at three presets in light
and dark, then checks that `diff.mjs --measured` flags that mistake and nothing else. It then
runs `diff.mjs --flutter` on the app, with the app's `test/uh_screens.dart`, and checks the
one command finds the same, plus a state the builder can't show reported as unreachable. It skips
where Flutter isn't installed. `FLUTTER` names another binary, such as an fvm one.

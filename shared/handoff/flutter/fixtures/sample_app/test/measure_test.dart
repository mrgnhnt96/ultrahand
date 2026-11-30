// Measures the Lists screen at the spec's presets, light and dark, into $UH_MEASURE_OUT.
// shared/handoff/flutter/measure.test.mjs runs this and checks the output with diff.mjs.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sample_app/main.dart';

import '../../../uh_measure.dart';

const presets = {
  'small': Size(360, 800),
  'small-landscape': Size(800, 360),
  'large-landscape': Size(932, 430),
};

void main() {
  for (final MapEntry(key: preset, value: size) in presets.entries) {
    for (final dark in [false, true]) {
      final name = 'lists.$preset${dark ? '.dark' : ''}';
      testWidgets(name, (tester) async {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(PantryApp(themeMode: dark ? ThemeMode.dark : ThemeMode.light));
        await tester.pumpAndSettle();
        await uhMeasure(tester, name);
      });
    }
  }
}

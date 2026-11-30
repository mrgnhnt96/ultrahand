// The builder `diff.mjs --flutter` asks for each screen in each state of the spec.
// shared/handoff/flutter/measure.test.mjs checks this app with it in one command.
import 'package:flutter/material.dart';
import 'package:sample_app/main.dart';

/// The widget that shows [screen] in [state] with [themeMode], or null when the app can't
/// show it (reported as unreachable).
Widget? uhScreen(String screen, String state, ThemeMode themeMode) => switch ((screen, state)) {
      ('lists', 'default') => PantryApp(themeMode: themeMode),
      _ => null,
    };

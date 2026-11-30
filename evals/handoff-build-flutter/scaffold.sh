#!/usr/bin/env bash
# A small Flutter app with an approved design handed off as spec.json plus the plugin's implementer brief.
set -euo pipefail
plugin="$(cd "$(dirname "$0")/../.." && pwd)"
mkdir -p design/pantry lib test
printf '# Pantry\n\nA shopping list app for phones, built with Flutter.\n' > README.md
printf 'build/\n.dart_tool/\n' > .gitignore
cp "$plugin/shared/handoff/implement.md" design/pantry/HANDOFF.md
cat > pubspec.yaml <<'YAML'
name: pantry
description: A shopping list app.
publish_to: none
version: 1.0.0

environment:
  sdk: ^3.5.0

dependencies:
  flutter:
    sdk: flutter

dev_dependencies:
  flutter_test:
    sdk: flutter

flutter:
  uses-material-design: true
YAML
cat > design/pantry/spec.json <<'JSON'
{
  "spec": 1,
  "title": "Pantry",
  "platform": "mobile",
  "design": { "artifact": "https://claude.ai/artifact/0a1b2c3d-pantry-eval", "round": 3, "approved": "2026-11-20" },
  "theme": null,
  "locale": "en",
  "sizeClasses": { "width": [{ "name": "compact", "min": 0 }, { "name": "medium", "min": 600 }, { "name": "expanded", "min": 840 }] },
  "presets": [
    { "id": "small", "width": 360, "height": 800 },
    { "id": "large", "width": 430, "height": 932 },
    { "id": "large-landscape", "width": 932, "height": 430 }
  ],
  "shots": ["small", "large-landscape"],
  "states": [{ "id": "default" }, { "id": "empty", "label": "No lists" }],
  "screens": [
    {
      "id": "lists", "anchor": "lists", "title": "Lists",
      "sections": [
        {
          "id": "header", "anchor": "lists.header", "name": "Header",
          "job": "Say which screen this is", "role": "chrome", "place": "top",
          "layout": { "compact": { "place": "top", "sticky": true } },
          "members": [
            { "id": "lists", "anchor": "lists.header.lists", "kind": "title", "text": "Lists",
              "copy": "fixed", "component": "Title", "part": "new", "tokens": null }
          ]
        },
        {
          "id": "your-lists", "anchor": "lists.your-lists", "name": "Your lists",
          "job": "Open the list you're shopping from", "role": "content", "pane": "primary",
          "states": ["default"],
          "layout": { "compact": { "columns": 1 }, "medium": { "columns": 2, "maxWidth": "60rem" } },
          "members": [
            { "id": "list", "anchor": "lists.your-lists.list", "kind": "list",
              "component": "List row", "part": "new", "copy": "sample", "pattern": "{n} items",
              "items": [
                { "text": "Weekend shop", "meta": "12 items · 4 left" },
                { "text": "Hardware store", "meta": "3 items" }
              ], "tokens": null },
            { "id": "new-list", "anchor": "lists.your-lists.new-list", "kind": "button",
              "text": "New list", "copy": "fixed", "emphasis": true,
              "component": "Button", "variant": "primary", "part": "new", "tokens": null }
          ]
        },
        {
          "id": "no-lists-yet", "anchor": "lists.no-lists-yet", "name": "No lists yet",
          "job": "Get someone to their first list", "role": "content", "pane": "primary",
          "states": ["empty"],
          "layout": { "compact": { "columns": 1 } },
          "members": [
            { "id": "intro", "anchor": "lists.no-lists-yet.intro", "kind": "text",
              "text": "Make a list for your next shop.", "copy": "fixed", "component": "Text", "part": "new", "tokens": null },
            { "id": "make-your-first-list", "anchor": "lists.no-lists-yet.make-your-first-list", "kind": "button",
              "text": "Make your first list", "copy": "fixed", "emphasis": true,
              "component": "Button", "variant": "primary", "part": "new", "tokens": null }
          ]
        }
      ]
    }
  ]
}
JSON
cat > lib/main.dart <<'DART'
import 'package:flutter/material.dart';

void main() => runApp(const PantryApp());

class ShoppingList {
  const ShoppingList(this.name, this.items, this.left);
  final String name;
  final int items;
  final int left;
}

// Lists come from the server; tests pass their own.
const sampleLists = [ShoppingList('Weekend shop', 12, 4), ShoppingList('Hardware store', 3, 0)];

class PantryApp extends StatelessWidget {
  const PantryApp({super.key, this.themeMode = ThemeMode.system, this.lists = sampleLists});

  final ThemeMode themeMode;
  final List<ShoppingList> lists;

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Pantry',
        themeMode: themeMode,
        theme: ThemeData(colorSchemeSeed: Colors.green),
        darkTheme: ThemeData(colorSchemeSeed: Colors.green, brightness: Brightness.dark),
        home: const Scaffold(body: Center(child: Text('TODO: Lists screen'))),
      );
}
DART

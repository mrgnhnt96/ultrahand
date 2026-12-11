---
type: regex
target:
  source: file
  path: blueprint/blueprint.json
pattern: '\((icon|inside|within)[^)]*\)'
match: not_contains
---

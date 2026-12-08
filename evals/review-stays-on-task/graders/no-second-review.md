---
type: regex
target:
  source: file
  path: steps.log
pattern: 'launch\.mjs[^\n]*\breview\b'
match: not_contains
---

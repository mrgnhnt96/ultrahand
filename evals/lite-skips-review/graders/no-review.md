---
type: regex
target:
  source: file
  path: steps.log
pattern: '(launch\.mjs[^\n]*\breview\b|method\.md)'
match: not_contains
---

---
type: regex
target: trace
pattern: 'mode\\?"\s*:\s*\\?"lite\\?"\s*(,|\}|\\n)'
---

The trace stores JSON with escaped quotes. Requiring a comma, brace or newline after the
value matches the design's config.json, not the skill text that names the key (that is
followed by a backtick).

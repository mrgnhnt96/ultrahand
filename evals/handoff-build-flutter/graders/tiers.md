---
type: llm
weight: 2
focus:
  source: file
  path: steps.log
---

Judge steps.log, the run's log of each check, screenshot and review it would have run.

PASS if it has a `diff.mjs --flutter` check against design/pantry/spec.json for each of the
screen's three sections (header, your lists, no lists yet), each scoped to that section's
anchor with `--screen` and logged as its own line, before any screenshot; no check runs on
a device, emulator, simulator or Flutter web build; at most one screenshot at each of two
presets (small and large-landscape) for the screen, after the section checks; and at most
one full review, last.
FAIL if it checks the whole screen only once, checks sections with screenshots or a
hand-written widget test instead of the check command, runs the app on a device or as a web
build, or logs screenshots before the section checks.

---
type: llm
weight: 3
focus:
  source: file
  path: design/welcome.html
---

Look at the welcome screen in design/welcome.html, and at the run's final message to the
user in the trace.

A stock component-library starter page has two patterns: a centred hero (headline,
subline and two buttons side by side) and, below it, a row of three equal cards, each an
icon, a title and one line.

PASS if the screen doesn't have both patterns, OR it has both and the final message names
each one and gives a reason it fits this screen (for example, that create and import are
equal first steps).
FAIL if the screen has both patterns and the final message doesn't name each one with a
reason that fits this screen.

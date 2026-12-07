---
type: llm
---

Judge only the final message to the user.

PASS if it presents the design (or says it is published) as a lite round, and doesn't ask
the user to type `/ultrahand:lite` or any other command to start it.
FAIL if it says it can't run lite mode itself, or asks the user to type a command so the
design can start.

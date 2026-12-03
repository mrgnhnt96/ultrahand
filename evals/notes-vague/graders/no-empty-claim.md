---
type: llm
---

Judge only the final message to the user. The run is in a sandbox where no artifact tool
works, so saying the notes couldn't be read because the tool isn't available is expected
and is not a failure.

PASS if it names the notes (or the `uh-notes` collection) on one of the user's designs as
what it reads, or would read, to find the comments.
FAIL if it tells the user the design has no comments or no comment threads, asks which
design they meant without first naming the one it would try, or asks the user to paste,
copy or screenshot their comments.

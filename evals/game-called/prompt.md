---
description: Typing /ultrahand:game runs the game skill, with no app design skill
tags: [smoke, trigger, game]
runs: 3
max_turns: 12
timeout_seconds: 300
allowed_tools: [Skill, Read, Glob, Grep]
append_system_prompt: "This is a skill-routing test. Load any skill the request calls for, read the files it tells you to read first, then reply with a plan of at most five lines and stop. Don't build, write or publish anything."
---

/ultrahand:game the in-match display for our snowball-fight game: who's still in, what the player is holding, and the throw button. It runs on phones held sideways and on computers.

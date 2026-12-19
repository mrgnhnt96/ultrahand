---
description: Asking for ultrahand's game skill in words runs it, though Claude can't call it directly
tags: [smoke, trigger, game]
runs: 3
max_turns: 12
timeout_seconds: 300
allowed_tools: [Skill, Read, Glob, Grep]
append_system_prompt: "This is a skill-routing test. Load any skill the request calls for, read the files it tells you to read first, then reply with a plan of at most five lines and stop. Don't build, write or publish anything."
---

Use ultrahand's game skill to design the touch controls for our sideways phone racing game: steering, boost and using an item.

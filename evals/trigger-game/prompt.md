---
description: A plain game display request loads ultrahand:game and no other ultrahand skill
tags: [smoke, trigger, game]
runs: 3
max_turns: 12
timeout_seconds: 300
allowed_tools: [Skill, Read, Glob, Grep]
append_system_prompt: "This is a skill-routing test. Load any skill the request calls for, read the files it tells you to read first, then reply with a plan of at most five lines and stop. Don't build, write or publish anything."
---

Design the on-screen display for our phone action game: health, ammo and the attack button, with the phone held sideways.

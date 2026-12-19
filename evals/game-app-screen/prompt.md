---
description: An app screen about games loads the mobile skill and never the game skill
tags: [smoke, trigger, game]
runs: 3
max_turns: 12
timeout_seconds: 300
allowed_tools: [Skill, Read, Glob, Grep]
append_system_prompt: "This is a skill-routing test. Load any skill the request calls for, read the files it tells you to read first, then reply with a plan of at most five lines and stop. Don't build, write or publish anything."
---

Design the match history screen for our iPhone app that tracks scores from your local basketball league's games. People check past results and tap one for the box score.

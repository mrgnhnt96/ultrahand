---
name: lite
description: Opt-in lite mode for the ultrahand design skills. The user starts it by typing /ultrahand:lite; when they ask for lite mode in their own words, Claude runs it through the mobile, tablet or desktop skill instead. Designs a mobile, tablet or desktop screen with the same principles, theme and self-check, but without explore, the blueprint or the independent review.
argument-hint: <what to design, e.g. "settings screen for our iPhone app">
disable-model-invocation: true
---

# ultrahand: lite

A lighter design round for when the owner wants a sound screen fast and doesn't want the
review loop. The design still follows every rule: lite drops the extra stages, not the
quality bar.

**Opt in only.** Lite runs when the user types `/ultrahand:lite`, or says in their own
words to use lite mode for this design. Never choose it yourself, not even for a small or
quick-sounding request: without the opt-in, the design skills run in full, review
included.

**Asked for lite, but this skill won't load?** Claude can't call this skill itself (it is
user-invoked only), so don't tell the user to type the command. Call the platform skill
instead (`ultrahand:mobile`, `ultrahand:tablet` or `ultrahand:desktop`): it runs lite
mode whenever the user asked for it in their own words, and it sends you back here.

## 1. Pick the platform skill

From the request, pick `mobile`, `tablet` or `desktop`, and read that skill
(`${CLAUDE_PLUGIN_ROOT}/skills/<platform>/SKILL.md`). If the platform isn't clear, ask in
one line. Follow that skill from step 1, with the changes below.

## 2. Keep

- **Lessons** (`design/LESSONS.md`), the **theme** and the theme rules.
- **Principles and presets** (step 2) and the **composition** rules (step 3): the section
  map, grouping with space, one emphasis per section.
- **The canvas build** (step 4) and **every preset** (step 5).
- **The self-check** (step 6), every item, checked by eye. The composition audit is
  optional. The non-negotiables still hold: WCAG 2.2 AA contrast in light and dark,
  minimum target sizes, 200% text, designed loading, empty and error states.
- **Notes, learning and handoff** (steps 8–10, minus the review line).

## 3. Skip

- **Explore** concepts: design the one direction the request implies.
- **The blueprint**: go straight to the full design.
- **The independent review** (step 7): publish once the self-check passes. Don't start
  `launch.mjs review` or a reviewer agent.

## 4. Mark the design as lite

Add `"mode": "lite"` to the design's `config.json`. The build copies it into the page's
`uh-config` script, so a design that exists only as an artifact still carries it. Later
rounds on this design (notes, corrections, small changes) stay lite, in this session or a
later one, until the owner
says to review it or to run the full flow. Then remove the key and run that skill's step 7
on the current design.

## 5. Present

Open with one line saying it's a lite round with no independent review, for example
"Lite round: self-checked, not independently reviewed." Then present as the platform
skill's step 8 says, without the **Review** note. Name any self-check item you accepted,
with the reason. Mention once that `/ultrahand:review`, or asking for a review, gives it
the full review.

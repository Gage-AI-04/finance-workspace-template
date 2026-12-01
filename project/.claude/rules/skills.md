---
paths:
  - ".claude/skills/**"
---

# Rules for skills

- Every skill folder holds two files: `SKILL.md` (the steps) and `context.md` (the facts), side by side.
- The first instruction under a `SKILL.md` title is: **First, read `context.md` in this folder.**
- Facts that change (paths, thresholds, people, formats) go in `context.md`, never in `SKILL.md`.
- A skill with no `context.md` is incomplete: create one from the template in `.claude/skills/new-skill/context.md` before running or editing it.
- Personal skills are named `<agent>-<what-it-does>`. Edit another agent's skill only with its owner's agreement.

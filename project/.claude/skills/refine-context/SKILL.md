---
name: refine-context
description: Improves the context document attached to a skill, after the skill got something wrong or something changed (a new source, a new rule, a new person). Use when someone types /refine-context, says a skill made a mistake, or says "remember this for next time" about a skill.
argument-hint: "[skill name]"
---

# Refine a skill's context

**First, read `context.md` in this folder.** It says what belongs in a context document and how to edit one safely.

## 1. Which skill
Use the argument if given. Otherwise list the folders in `.claude/skills/` and ask which. Open both
`.claude/skills/<skill>/SKILL.md` and `.claude/skills/<skill>/context.md`.

If the skill belongs to someone else (its name starts with another agent's name), say so: the change will be visible
to its owner on GitHub, and they should agree to it. Ask whether to continue.

If the skill has no `context.md`, create one from the template in `../new-skill/context.md`, and add "First, read
`context.md` in this folder." as the first line under the title in its `SKILL.md`.

## 2. What to fix
Ask what went wrong or what changed. Get the specifics: the wrong output, the right one, and why. If this
conversation just ran the skill and was corrected, propose the fix yourself and ask them to confirm.

## 3. Decide where it goes
- A fact (a path, a definition, a threshold, a person, a format): `context.md`, in the matching section.
- A recurring mistake: one line in "Lessons": date, what went wrong, what to do instead.
- A change to the order or method of the work: that is `SKILL.md`, not context. Say so and make the change there only if they agree.

## 4. Edit
- Tell the person first: "Claude Code will ask your permission to edit in the `.claude` folder. Choose Yes."
- Change only what the correction needs. Do not rewrite sections that were not wrong.
- If a new fact contradicts an old one, replace the old one; do not keep both.
- Add a line to "Change log": date, who, what changed.
- Show them the before and after of each changed line.

## 5. Prove it
Offer to run the skill again on the same input to show the fix works. The change is on GitHub already.

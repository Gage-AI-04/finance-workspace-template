---
name: new-skill
description: Creates a new skill (a saved, repeatable procedure that becomes a slash command) for the person's agent, always with a context document beside it. Use when someone types /new-skill, says "save this as a skill", or repeats a task they have done before.
argument-hint: "[what the skill should do]"
---

# Create a skill

**First, read `context.md` in this folder.** It explains what makes a good skill, the naming rules and the two
templates you must use.

Explain to the person, in one line each, what you are doing. They may be new to this.

## 1. Whose skill, and what for
1. Whose agent is it for? Default: the person you are talking to (`git config user.name`, matched to `agents/*/CLAUDE.md`).
2. What should it do? If this conversation just did the task, use that, step by step, as the draft. Otherwise ask them to walk you through it once.
3. Ask: "What do you have to know to do this right that isn't obvious?" (Definitions, which file is the real source, tolerances, who to send it to, past mistakes.) Those answers go in the context document, not in the steps.

## 2. Name it
`<agent>-<what-it-does>`, lowercase, hyphenated, short: `maria-ap-aging`, `cfo-flash-report`. Check
`.claude/skills/` so the name is not taken. Tell them: "You will run it by typing `/<name>`."

## 3. Write two files
Folder: `.claude/skills/<name>/`. **Before you write, tell the person:** "Claude Code will ask your permission to save
in the `.claude` folder, where commands live. Choose Yes." Write both files before running anything else.
- `SKILL.md` from the skill template in `context.md`. **Its first instruction must be: "First, read `context.md` in this folder."** Steps only: what to do, in order, and how to check the result.
- `context.md` from the context template in `context.md`. Facts only: purpose, definitions, sources, rules, an example of good output, lessons, change log.

Rule of thumb: if it would change next month (a file path, a threshold, a person), it goes in `context.md`. If it is how the job is done, it goes in `SKILL.md`.

## 4. Register it
Add one line under "Skills" in `agents/<agent>/CLAUDE.md`: `` `/<name>`: <what it is for> ``.

## 5. Try it
Run it once now with them, on real files if they have them. If anything was wrong, fix `context.md` (facts) or
`SKILL.md` (steps), and say which and why. Tell them:
- "Type `/<name>` any time to run it. Teammates can use it too."
- "If it gets something wrong, type `/refine-context <name>` and tell it what to fix."

The files are on GitHub already; the sync runs on its own.

# Context: new-skill

Read before running `/new-skill`. Refine it with `/refine-context new-skill`.

## Purpose
Turn something a person repeats into a one-word command, with its facts kept in a context document that is easy to
correct over time.

## Definitions
- **Skill:** a folder in `project/.claude/skills/<name>/`. Claude Code turns it into the command `/<name>`, usable by everyone in the workspace.
- **SKILL.md:** the steps. Changes rarely.
- **context.md:** the facts the steps depend on. Changes often. Every skill has one, in the same folder as its `SKILL.md`, and every `SKILL.md` starts by telling Claude to read it.

## What makes a good skill
- The person has done it at least once for real, so the steps are known, not guessed.
- It ends with a check: totals match a source, every row accounted for, a person reviews it.
- It does one job. Two jobs are two skills.
- It never pays, approves or sends anything outside the team.

## Naming
`<agent>-<what-it-does>`: lowercase, hyphens, no spaces. The agent prefix shows whose it is and prevents clashes.
Workspace tools (`claim-seat`, `new-skill`, `refine-context`, `setup-chrome`) have no prefix.

## Skill template (SKILL.md)
```
---
name: <name>
description: <What it does and when to use it, in one or two sentences. Claude uses this to decide when the skill applies.>
argument-hint: "[<what to type after the command, if anything>]"
---

# <Title>

**First, read `context.md` in this folder.** Follow it over anything here if they disagree.

## Inputs
- <File or information needed, and where it usually is>

## Steps
1. <Step>
2. <Step>

## Check before calling it done
- <How to prove the result is right>

## Output
- <What file is produced, where, and in what format>

## After running
If the person corrected anything, offer `/refine-context <name>` to record it.
```

## Context template (context.md)
```
# Context: <name>

Read before running `/<name>`. The skill holds the steps; this file holds the facts. Refine with `/refine-context <name>`.

## Purpose
<Why this exists and who uses the result.>

## Definitions
- <Term>: <what it means here>

## Sources
| What | Where it is | How often it updates | Notes |
| --- | --- | --- | --- |

## Rules and preferences
- <Tolerances, formats, who signs off, things to avoid>

## Example of good output
<A short example, or the path to one.>

## Lessons
<One line per correction: date, what went wrong, what to do instead. Newest first.>

## Change log
- <date>: created by <name>.
```

## Lessons
<None yet.>

## Change log
- <date>: created with the workspace template.

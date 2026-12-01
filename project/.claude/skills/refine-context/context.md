# Context: refine-context

Read before running `/refine-context`. Refine it with `/refine-context refine-context`.

## Purpose
Keep each skill's facts accurate as the business changes, so skills get better with use instead of drifting.

## What belongs in a context document
- Purpose, definitions, sources and where they live, rules and tolerances, an example of good output.
- Lessons: corrections that came from real runs.
- A change log.

## What does not
- The steps of the work (those are `SKILL.md`).
- Passwords, account numbers, personal data, salaries. Point to `private/` instead ("the bank login is in the owner's `private/` folder").
- Opinions or guesses. If a fact is uncertain, write it as "unconfirmed: <fact>, check with <person>".

## Editing safely
- One correction, one edit. Small, dated, attributed.
- A context document over about 150 lines is a sign the skill does too much; suggest splitting it.
- Other people's skills: their owner should agree. Everyone can see every change on GitHub, with who made it.

## Lessons
<None yet.>

## Change log
- <date>: created with the workspace template.

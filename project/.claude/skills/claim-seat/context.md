# Context: claim-seat

Read before running `/claim-seat`. The skill holds the steps; this file holds the facts it depends on. Refine it with
`/refine-context claim-seat`.

## Purpose
Turn an open seat into a working agent for one person, in one sitting, and leave them able to do one real task and
make their first skill.

## Definitions
- **Seat:** a placeholder agent folder, `project/agents/seat-<n>/`, with `status: open`. Seat 1 is reserved for the CFO.
- **Agent:** the person's own Claude setup: `agents/<name>/CLAUDE.md` plus their skills.
- **Skill:** a saved procedure, `.claude/skills/<name>-<skill>/` holding `SKILL.md` (steps) and `context.md` (facts).

## The questionnaire
Ask in this order, one at a time. The note says what the answer is for.

| # | Question | Goes into |
| --- | --- | --- |
| 1 | What is your job title, and who do you report to? | About my owner |
| 2 | How comfortable are you with files, spreadsheets and AI tools: new, some, or comfortable? | How much Claude explains |
| 3 | Walk me through a normal week. What do you do every week, every month, and at month-end? | What I help with |
| 4 | Which of those take the most time or are the most repetitive? | Ranks "What I help with" |
| 5 | Which systems, reports and files do you use? Where does each come from? (For example: QuickBooks export, bank portal, an Excel tracker.) | Systems and files |
| 6 | Who sends you work, and who do you send work to? | Handoffs |
| 7 | Is there anything Claude must never do or never touch for you? | Never |
| 8 | How do you like answers: short or detailed, tables or sentences? | About my owner |
| 9 | Pick two tasks to start with: things you do often, low risk, under an hour. | Starter tasks |

Good starter tasks: reformat an export, reconcile two lists, summarise an aging report, draft a variance commentary,
build a checklist. Avoid for a first task: anything that pays, approves, or emails outside the team.

## Rules for the agent file
- Under 70 lines. Facts about the job, not a biography.
- No salaries, passwords, account numbers or personal details beyond name, title and work email.
- "Never" always includes: no payments, no approvals, nothing sent outside the team.
- Where an answer was vague, write "not known yet" and add it to Gotchas as something to find out.

## Lessons
<One line per problem met in a real claim, newest first: date, what happened, what to do instead.>

## Change log
- <date>: created with the workspace template.

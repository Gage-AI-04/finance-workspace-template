# Context: claim-seat

Read before running `/claim-seat`. The skill holds the steps; this file holds the facts it depends on. Refine it with
`/refine-context claim-seat`.

## Purpose
Turn an open seat into a working agent for one person, in one sitting. When it is done, the agent knows **the company**
(what it is, what it does, how its finance works), **the person's role** (what they do, for whom, with what authority),
and **the resources** the work depends on (systems, documents, examples), and the person has done one real task with it.

## Definitions
- **Seat:** a placeholder agent folder, `project/agents/seat-<n>/`, with `status: open`. Seat 1 is reserved for the CFO.
- **Agent:** the person's own Claude setup: `agents/<name>/CLAUDE.md` plus their skills.
- **Company profile:** `project/docs/COMPANY.md`, shared by every agent. `status: not filled` until the first claim fills it.
- **Skill:** a saved procedure, `.claude/skills/<name>-<skill>/` holding `SKILL.md` (steps) and `context.md` (facts).

## How to ask
- One question at a time, in plain words. Give an example answer when a question might be unclear.
- Summarise each answer back in one line before moving on.
- "I don't know" is a fine answer: write "not known yet" and move on. Never guess.
- Never ask for passwords, account numbers, salaries or personal details. If they offer one, don't write it down.
- Tell them roughly how long it takes: about 45 minutes the first time (company questions included), about 30 after.

## Part A: the company
**Only if `project/docs/COMPANY.md` says `status: not filled`.** Ask these, then fill the profile.
If it is already filled, skip to "If the company profile is already filled" below.

| # | Question | Goes into (COMPANY.md) |
| --- | --- | --- |
| A1 | What is the company's legal name, and does it trade under any other names? | The company |
| A2 | In plain words, what does the company do? What does it sell or provide? | The company |
| A3 | Who are its customers? | The company |
| A4 | Roughly how big is it, and where does it operate (states, countries, offices, warehouses)? Share only what you're comfortable with. | The company |
| A5 | Is it one company, or several legal entities (subsidiaries, holding company)? What is each for? | Legal entities |
| A6 | What is the fiscal year, and how does month-end close work (how many days, key deadlines)? Any quarterly, audit, tax or budget deadlines? | Money and calendar |
| A7 | Which currency or currencies? | Money and calendar |
| A8 | Which systems does finance use? (Accounting software, bank portals, payroll provider, spreadsheets, shared drive.) Just names, no logins. | Systems |
| A9 | Who is on the finance team, what is each person's role, and who reports to whom? | Finance team |
| A10 | What are the key policies and limits? For example: who can approve a payment and up to what amount, the expense policy, how a new vendor is set up. Where is the full version kept? | Policies and limits |
| A11 | Who outside the company does finance work with? (Auditors, tax advisors, bank, outsourced payroll.) | Outside partners |
| A12 | Are there words, acronyms or report names people use here that an outsider wouldn't know? | Words we use |
| A13 | What matters most to finance this year? | Priorities this year |

If the person is not the CFO, they answer what they know; everything else is "not known yet" and listed under
"To confirm" for the CFO.

### If the company profile is already filled
Read it to them in five short lines, then ask: "Is anything here wrong, missing, or different for your part of the
job?" Put anything that only matters to their role in their own agent file. Put suggested changes to the company
profile under its "To confirm" section; do not change the rest of it (the CFO owns it).

## Part B: their role

| # | Question | Goes into (their agent file) |
| --- | --- | --- |
| B1 | What is your job title? | About my owner, frontmatter `role` |
| B2 | Who do you report to, and does anyone report to you? | My role |
| B3 | In a few sentences, what are you responsible for? What would go wrong if you were away for a month? | My role, Mission |
| B4 | Walk me through a normal week. What do you do every week, every month, at month-end, every quarter, every year? | What I help with |
| B5 | Which of those take the most time, or are the most repetitive? | Ranks "What I help with" |
| B6 | What decisions can you make on your own, and what needs someone else's sign-off? Any approval limits? | My role: authority |
| B7 | What do you produce, and who receives it? (Reports, reconciliations, payments for approval, journal entries.) | Handoffs, What I help with |
| B8 | Who sends you work, and in what form? | Handoffs |
| B9 | Which systems and files do you use, and where does each come from? (Exports you download, trackers you keep.) | Systems and files |
| B10 | What are your deadlines, and what happens if one is missed? | My role: deadlines |
| B11 | How do you know your work is right? What do you check it against? | What good looks like |
| B12 | What mistakes are easy to make in your job? | Gotchas |
| B13 | Is there anything Claude must never do or never touch for you? | Never |

## Part C: resources the agent needs

| # | Question | Where it goes |
| --- | --- | --- |
| C1 | Which documents explain how things are done here? (Chart of accounts, close checklist, policies, org chart, procedure notes.) Where does each live? | Company-wide → `docs/reference/` and the "Reference documents" table in `COMPANY.md`. Theirs only → `agents/<name>/work/reference/`. List both in their agent file under "Resources". |
| C2 | Do you have an example of your work done well (a past report or reconciliation) that the agent can learn from? | `agents/<name>/work/reference/`, listed under "Resources" |
| C3 | Which reports or exports do you download regularly, and from where? | Systems and files; suggest `/add-env` for IDs and folder paths |
| C4 | Is there anything the agent will need that you don't have yet? (Access, a report, a decision.) | Gotchas, as "to get"; tell them to raise it with the CFO |

For each document they can share now: copy it in (company-wide to `docs/reference/`, theirs to their `work/reference/`).
Before copying, check it has no account numbers, passwords, salaries or personal data. If it does, it goes in
`private/` instead, or they make a cleaned copy first. A document they can't share now is listed with where it lives.

## Part D: how they like to work

| # | Question | Goes into |
| --- | --- | --- |
| D1 | How comfortable are you with files, spreadsheets and AI tools: new, some, or comfortable? | About my owner (how much to explain) |
| D2 | How do you like answers: short or detailed, tables or sentences? | About my owner |
| D3 | Pick two tasks to start with: things you do often, low risk, under an hour. | Starter tasks |

Good starter tasks: reformat an export, reconcile two lists, summarise an aging report, draft variance commentary,
build a checklist. Avoid for a first task: anything that pays, approves, or emails outside the team.

## Rules for the agent file
- Facts about the job, not a biography. Under about 100 lines, not counting the file tree.
- "My company" holds only what matters to this role, plus a pointer to `docs/COMPANY.md`; don't copy the whole profile.
- No salaries, passwords, account numbers or personal details beyond name, title and work email.
- "Never" always includes: no payments, no approvals, nothing sent outside the team.
- Where an answer was vague, write "not known yet" and add it to Gotchas as something to find out.

## Lessons
<One line per problem met in a real claim, newest first: date, what happened, what to do instead.>

## Change log
- 2026-12-02: added company, role and resources questions (Parts A to D) and the shared company profile.
- 2026-12-01: created with the workspace template.

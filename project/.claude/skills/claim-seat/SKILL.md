---
name: claim-seat
description: Claims an open seat in the finance workspace for a new person. Fills the seat with their name, interviews them about the company (filling the shared company profile the first time), their role and the resources their work depends on, writes their agent's CLAUDE.md, does a first real task with them, and shows them how to make skills. Use when someone types /claim-seat, says they are new, or asks to set up their agent.
argument-hint: "[your name]"
---

# Claim a seat

**First, read `context.md` in this folder.** It holds the questionnaire, the rules for what goes in an agent file,
and lessons from earlier claims. Follow it over anything here if they disagree.

The person is probably new to Claude Code. Ask **one question at a time**, in plain words. Explain each file before
you write it. Never ask for passwords, bank details or salaries.

## 1. Who and which seat
1. If a name was given as an argument, use it; otherwise ask for their full name and work email.
2. Set git identity for this workspace **before writing any file** (the GitHub sync needs it):
   `git config user.name "<Full Name>"` and `git config user.email "<email>"`.
3. Find open seats: `project/agents/seat-*/CLAUDE.md` with `status: open`. The CFO takes the seat reserved for the CFO; anyone else takes the lowest open seat. If none is open, say so and ask whether to add `seat-<next>` (tell them the CFO should know).
4. Agent name: their first name, lowercase (`maria`). If taken, add the last initial (`maria-k`).

## 2. The company
Open `docs/COMPANY.md`.
- **`status: not filled`:** run Part A in `context.md`, one question at a time. Then fill `docs/COMPANY.md`, set `status: filled`, `last-updated` to today, and read it back in five lines: "This is what every agent will know about the company. Anything wrong?" Fix it.
- **Already filled:** follow "If the company profile is already filled" in `context.md`.

## 3. Their role
Run Part B in `context.md`, one question at a time. Summarise each answer back in one line before moving on.

## 4. Resources
Run Part C in `context.md`. Copy in the documents they can share now (checking each for private data first), and
list every resource, shared or not, with where it lives.

## 5. How they like to work
Run Part D in `context.md`.

## 6. Write their agent
1. Rename the seat folder: `git mv agents/seat-<n> agents/<name>`.
2. Write `agents/<name>/CLAUDE.md` from `agent-template.md` in this folder, filled from Parts B to D, with "My company" holding what matters to this role from `docs/COMPANY.md`. Leave no `<placeholder>`; write "not known yet" instead.
3. The seat already has `work/` (its working files) and `.env.local`; they move with the rename. Tell them: "Your files go in `agents/<name>/work/`."
4. Create `.claude/agents/<name>.md` so anyone can call this agent. **Before you write it, tell the person:** "Claude Code will now ask your permission to write in the `.claude` folder, where commands and agents live. Choose Yes." If they decline, skip this file and say "use the `<name>` agent" still works through their `CLAUDE.md`.
   ```
   ---
   name: <name>
   description: <the description from their CLAUDE.md>
   model: opus
   ---
   You are the <name> agent. Read agents/<name>/CLAUDE.md (who you are and your role), docs/COMPANY.md (the company) and docs/TEAM_CONTRACT.md in the project folder, then do the task you were given.
   ```
5. In `CLAUDE.md` (project), change the seat's row in the Teams table to their name, role, folders and status `claimed`.
6. Show them their `CLAUDE.md`. Read back in a few lines what the agent now knows: the company, their role, their resources. Ask what is wrong or missing. Fix it.

Tell them: "These files are already on GitHub. Your teammates can see your agent and use it."

## 7. First task, together
Take Starter task 1.
1. Ask for the file(s) it needs. Real exports with account numbers or personal data go in `../private/`; everything else in `agents/<name>/work/`. Explain why.
2. Do the task with them, explaining each step in one line. Check the result against its source before calling it done.
3. Tick it in their `CLAUDE.md`.
4. Ask: "You'll do this again. Shall we save it as a skill, so next time it's one command?" If yes, run `/new-skill` and use this task.

If they don't have the files today, skip to 8 and leave task 1 unticked.

## 8. Show them around (a few lines, no more)
- `/setup`: re-check your computer and see every command, any time.
- `/new-skill`: turn something you repeat into a one-word command.
- `/refine-context <skill>`: teach a skill something it got wrong.
- `/setup-chrome`: let Claude work in websites through your Chrome browser.
- `/add-env`: save a login, ID or folder path to your private settings file, without opening it.
- `/share-file`: give the team a copy of one of your files, in `shared/`.
- `/connect-tools`: connect Claude to your systems (Drive, Outlook, accounting software), once the workspace is private.
- "use the `<teammate>` agent to …": borrow a teammate's agent.
- Everything you and Claude save goes to GitHub automatically. Never put passwords in a file; use `private/`.

End with Starter task 2 as their next step, and remind them to tell the CFO their seat is claimed.

## 9. Learn
If anything in the questionnaire confused them or a step failed, add one line to "Lessons" in `context.md`.

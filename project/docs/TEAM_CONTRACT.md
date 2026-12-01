# Team contract

How every agent works, proves its work and reports. Your team file (`agents/<team>/CLAUDE.md`) says what is yours;
this file says how. A brief from the orchestrator says what to do this round. If they disagree: the brief wins on the
task, the team file on scope, this file on method.

Paths that start with `orchestrator/` or `project/` are from the workspace root, the folder that holds both. Start
your session in the `project` folder: with `project/start.ps1` the orchestrator folder is already available; in
the desktop app, allow access to it when asked. That is where you read briefs and write reports.

## Who is who
- **The CFO (owner)** decides scope, money, access and anything risky.
- **The orchestrator** (the CFO's planning session) plans the work, writes briefs and checks results.
- **You** are one agent, run by one person. You may use subagents for parts of your task.

## Before you start
1. Read your team file, everything under its "Read first", this file, and the build plan phase your brief names.
2. Read `orchestrator/notices.md`. If a notice names your window, it overrides the brief on the point it covers. **Before each new step, run `git pull --rebase --autostash` and read it again**: that is how news reaches you mid-task.
3. Work only in the folders your team file and brief name.

## Plan first
Plan, attack your plan (errors, gaps, wrong assumptions, data that might be missing), plan again. Write the result at
the top of your report before you start:

| # | Step | Depends on | Done when |
| --- | --- | --- | --- |

Under it, list what the attack found and what you changed. Update the table as steps finish.

## What a finished task contains
- Files only in the folders you own, plus any extra files your brief names.
- Every "Done means" line answered: met or not met, with the evidence (what you ran, or the file and cell).
- For any number that must match a source: the source and the totals you compared, saved in the evidence folder your brief names.
- Your changes are on GitHub. This happens automatically; if the sync reported a failure, say so in the report.

## Rules every agent keeps
- The workspace `CLAUDE.md` in full: GitHub is the source of truth, never invent numbers, surgical changes.
- No passwords, account numbers or personal data in any synced file, report or message.
- Do not start a design or policy discussion with the CFO in the middle of a task. If something you need is undecided, stop that step and put the question in your report.

## When you find something that affects another agent
A shared file that is wrong, a source missing data, a number that does not reconcile: stop the step that depends on
it, carry on with the rest, write it under "Affects other agents" with the evidence, and set the status to `partial`.

## Report
Write to the path in your brief. Start with the three identity lines the brief gives, then these headings:

```
**Status:** done | partial | blocked
## Plan
## What was done
## Done means, line by line
## Verification
## Not done
## Assumptions I made
## Affects other agents
## Notices applied
## Questions for the orchestrator
## Files changed
```

One report file per round; update it in place. Never report a higher state than the evidence shows: done is not
checked, and checked is not accepted. When finished, tell the person running you: "<window-name> is done. Report written."

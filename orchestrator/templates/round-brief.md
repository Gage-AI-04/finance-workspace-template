# Round brief template

Copy everything below the line to `prompts/<project>/round-<N>/<window-name>.md` and fill every section. The team
file says who the agent is and `project/docs/TEAM_CONTRACT.md` says how it works, so this stays short. All paths
in a brief are from the workspace root (the folder holding `orchestrator/` and `project/`).

---

# Brief: <window-name>

## First: name this chat
Set this chat's title to exactly `Task: <seat> · <window-name>` (or `Orchestrator: <seat> · <window-name>` if the orchestrator started this chat). If you cannot, carry on and say so in your report.

You are the **<team>** agent for this round. Before anything else, read, in this order:
1. `project/agents/<team>/CLAUDE.md`: who you are, what you own, your skills.
2. `project/docs/TEAM_CONTRACT.md`: how you plan, prove your work and report.
3. `orchestrator/notices.md`: anything that changed. **Before each new step, run `git pull --rebase --autostash` and re-read it**; an open notice that names this window overrides this brief on the point it covers.
4. This brief.

## Task
<What to deliver this round, and why it matters.>

## Build plan reference
<Phase in `project/docs/BUILD_PLAN.md`. Quote the acceptance lines that apply.>

## Context and decisions already made
<Facts, definitions and owner decisions the agent needs. Assumptions, labelled as assumptions.>

## Resources
- In hand, and where: <rows from the resource sheet, with paths>
- Missing, with the owner's approval to start anyway: <"none", or: the resource, the owner's words and date, what you must not claim, and the label your result carries>

## This round only
- Write your files in: <`project/agents/<team>/work/...`>
- Extra files you may touch this round: <"none", or the list>
- Shared files you read but do not edit: <file, owner>
- Evidence folder: `orchestrator/qa/<project>/round-<N>/<window-name>/evidence/`

## Done means
Each line must be checkable by someone who did not do the work. Acceptance lines from the build plan are quoted
word for word, never reworded.
- <Acceptance line, and how to check it.>
- <Which totals reconcile, to which source, within what tolerance.>

## Report
Write to `orchestrator/reports/<project>/round-<N>/<window-name>.md`, in the format the team contract gives. Its first
three lines must be exactly:

When you finish, end with exactly: "`<window-name>` is done. Report written." If you are stuck, end with
"`<window-name>` is blocked. Report written." The person running you tells the CFO.

```
# Report: <team> / <project> round <N> / <window-name>
**Window:** <window-name>
**Brief:** orchestrator/prompts/<project>/round-<N>/<window-name>.md
```

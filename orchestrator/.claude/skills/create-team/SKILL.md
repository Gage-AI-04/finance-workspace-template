---
name: create-team
description: Creates, changes or retires an agent (team) in the finance workspace. Use when planning shows work no existing agent can take, when an agent's scope must change, when a teammate's new agent must be registered, or when an agent is no longer needed.
---

# Create, change or retire an agent

**First, read `context.md` in this folder.** It holds the facts this skill depends on and lessons from earlier runs.

An agent is cheap to create and costly to coordinate. Reuse first. A person joining the team claims a seat with
`/claim-seat` instead; this skill is for agents the orchestrator needs that no person runs, and for changes.

## 1. Reuse check (always first)
1. Read the Teams table in `orchestrator/CLAUDE.md`.
2. Name the existing agent closest to the need.
3. Answer in the project plan:
   - Could that agent do this with a new brief? Then write the brief. Stop.
   - Could it do this with one new skill? Then add the skill (step 4 only). Stop.
   - Would it mix two unrelated jobs in one folder? Only then create an agent.
4. A new agent needs the owner's approval. Say why reuse failed.

## 2. Gather the inputs
- **Name:** short, lowercase, hyphenated; unique.
- **Owner:** the person who runs it and answers for its folder.
- **Mission:** two sentences.
- **Folders it owns:** its seat folder `project/agents/<team>/` (with `work/`) and any shared file it owns in `project/shared/README.md`.
- **Data and access** it needs, each checked in `access.md`. An agent whose inputs are not `have` can be defined but not started.
- **What good looks like:** three checkable statements.

## 3. Check ownership does not overlap
Read every `project/agents/*/CLAUDE.md`. No folder or shared file may have two owners. Fix the overlap before writing.

## 4. Write the files
- `project/agents/<team>/CLAUDE.md` from `project/.claude/skills/claim-seat/agent-template.md`. Fill every section; under 60 lines. Method lives in `project/docs/TEAM_CONTRACT.md`; do not copy it in.
- Skills: `project/.claude/skills/<team>-<skill>/`, holding `SKILL.md` and `context.md`, using the templates in `project/.claude/skills/new-skill/context.md`. Every `SKILL.md` starts with "First, read `context.md` in this folder." Only for a procedure whose real steps you know. Never invent one.
- `project/.claude/agents/<team>.md`, so anyone can call the agent as a subagent:
  ```
  ---
  name: <team>
  description: <same description as the team file>
  model: opus
  ---
  You are the <team> agent. Read agents/<team>/CLAUDE.md (who you are and your role), docs/COMPANY.md (the company) and docs/TEAM_CONTRACT.md in the project folder, then do the task you were given.
  ```
- `project/agents/<team>/work/README.md`: one line saying this is the agent's working folder, and `project/agents/<team>/.env.example`.

These files sync to GitHub automatically.

## 5. Test it cold
Give a fresh read-only subagent only the team file, the contract and one sample brief. Ask: What do you own and not
touch? What do you write first, and where? What would you do if a task needed a file outside your folders? What is
missing or ambiguous? Fix what it could not answer.

## 6. Register it
Add one row to the Teams table in `orchestrator/CLAUDE.md` and in `project/CLAUDE.md`, matching the team file. Status
`active` once the owner approves; record the approval in `decisions.md`. An agent is given work only when `active`.

## Changing or retiring
Re-run step 3 if its folders change, and update both Teams tables. If a running agent is affected, send a notice.
To retire: set status `retired`, say who took its folders, and leave the team file with a first line saying it is
retired and when. Do not delete it.

# Context: create-team

Read before running `create-team`. The skill holds the steps; this file holds the facts. Refine with the same
method as `/refine-context` (in `project/.claude/skills/refine-context/`).

## Purpose
Keep the set of agents small, with no two owning the same folder, so automatic syncing never collides.

## Definitions
- **Seat:** a placeholder for a person, `project/agents/seat-<n>/`, claimed with `/claim-seat`.
- **Agent (team):** `project/agents/<name>/CLAUDE.md`, plus skills in `project/.claude/skills/<name>-*/`, plus a pointer in `project/.claude/agents/<name>.md` so anyone can call it.
- **Owner:** the person who answers for an agent's folder. Agents the orchestrator creates are owned by the CFO.

## Where things are
| What | Path |
| --- | --- |
| Agent file template | `project/.claude/skills/claim-seat/agent-template.md` |
| Skill and context templates | `project/.claude/skills/new-skill/context.md` |
| Teams tables to keep in step | `orchestrator/CLAUDE.md` and `project/CLAUDE.md` |

## Rules
- Reuse before creating. A new agent needs the CFO's approval, recorded in `decisions.md`.
- No folder or shared file has two owners.
- Every skill has a `context.md` beside its `SKILL.md`.

## Lessons
<None yet.>

## Change log
- <date>: created with the workspace template.

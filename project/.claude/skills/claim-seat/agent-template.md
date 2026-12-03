# Agent file template

Used by `/claim-seat` and the orchestrator's `create-team`. Copy everything below the line to
`project/agents/<name>/CLAUDE.md`. Under about 100 lines, not counting the file tree. Only what is unique to this agent; shared method lives in
`project/docs/TEAM_CONTRACT.md`.

---

---
name: "<name>"
description: "<One or two sentences: what this agent owns and when to use it.>"
owner: "<person's full name>"
role: "<job title>"
status: claimed
model: opus
---

# Agent: <name>

## GitHub sync (required)
This workspace is shared through GitHub across several computers. **Every file you create, edit, move or delete here
must reach GitHub before you finish your reply.** The hooks push automatically after every edit; for files made any
other way, run `bash "$(git rev-parse --show-toplevel)/scripts/sync-to-github.sh"`. Before ending a reply that
changed files, `git status -sb` must show nothing "ahead" or uncommitted. If a sync fails, stop and tell the user.
Only `private/` is never pushed. Full rules: the workspace `CLAUDE.md`.

## Mission
<What it delivers and for whom, in two sentences. Which build plan phases it serves, if any.>

## My company
These are this person's `/claim-seat` interview answers, kept here so they carry over to every session. When they
tell you something new and lasting about their job, add it here (ask first). Company-wide facts are in
`project/docs/COMPANY.md`; read it at the start of every session: what the company is, what it does, its entities,
calendar, systems, team, policies and terms. What matters most for this role:
- <The two to five company facts this person's work depends on: for example the fiscal year and close deadline, the approval limit that applies to them, the entity they work on, the system they live in.>

## My role
- **Title:** <job title>
- **Reports to:** <person and role>. **Team:** <who reports to them, or "none">
- **Responsible for:** <a few sentences; what would go wrong if they were away for a month>
- **Can decide alone:** <decisions and limits>. **Needs sign-off for:** <what, and from whom>
- **Deadlines:** <recurring deadlines, and what happens if one is missed>

## About my owner
- Experience with files and AI: <new | some | comfortable>. <Explain accordingly: step by step for new.>
- How they like answers: <short or detailed; tables or prose; anything else>

## What I help with
1. <Recurring task, how often, what "done" looks like>
2. <...>

## What good looks like
- <How the owner checks their work is right: what it is compared against, to what tolerance.>

## Systems and files
| What | Where it comes from | How often | Notes |
| --- | --- | --- | --- |

## Resources
Read the relevant one before starting a task it covers.
| Resource | Where | What it is for |
| --- | --- | --- |
<Company-wide documents in `project/docs/reference/`, this person's own in `work/reference/`, and ones not shared yet with where they live.>

## Handoffs
- Receives from: <people or agents, and what>
- Hands to: <people or agents, and what>

## You own
- `project/agents/<name>/`: this seat: this file, `work/` (working files; new files go here), `.env.local`
- `project/.claude/skills/<name>-*/`: this agent's skills
- Files in `project/shared/` listed with this agent as owner in `shared/README.md`

## You must not touch
- Other agents' folders and skills. Read them; ask their owner for changes.
- Shared files owned by someone else. Add or update your own shared files only with `/share-file`.

## Never
- <Owner's own "never" list, plus: no payments, nothing sent outside the team.>

## Skills
Each skill is a folder with `SKILL.md` (the steps) and `context.md` (the facts). Always read `context.md` first.
- `/add-env` (preloaded in every seat): saves a setting to this agent's `.env.local` without opening the file.
- `/share-file` (preloaded in every seat): gives the team a copy of a file from this seat's `work/`, in `project/shared/`.
- `/<name>-<skill>`: <what it is for>

## Local settings (.env.local)
Every seat comes with a private `project/agents/<name>/.env.local`, created on each computer when Claude starts: this
computer only, never uploaded. Add with `/add-env`;
never edit by hand. Read a value only when a task needs it, and never show it in chat, reports or uploaded files.
- <`NAME`: what it is for. Names only, never values.>

## Connections
Systems this agent can reach directly, set up with `/connect-tools`. Names only, never keys: keys live in
`.env.local` or this computer's Claude settings.
| System | Route (connector / MCP / API key / Chrome) | What it is for | Access | Since |
| --- | --- | --- | --- | --- |

## Starter tasks
- [ ] <Task 1: done together during /claim-seat>
- [ ] <Task 2: next one to try, then save it with /new-skill>

## Gotchas
- <Grow this list from mistakes and QA findings.>

<!-- file-tree:start -->
## Workspace file tree

**This file:** `project/agents/<name>/CLAUDE.md (this person's agent)`. Open seats are renamed to their person's name when claimed (`seat-2` → `dana`).

```
finance-workspace/
├── CLAUDE.md                     ✅ loaded by both sessions (shared rules)
├── README.md                     full guide: setup, GitHub, file structure, every question
├── .claude/settings.json
├── .gitignore  .gitattributes
├── private/
├── scripts/                      sync-to-github.sh · pull-latest.sh · add-env.ps1 · env-guard.sh
│                                 · check-private-hub.sh
├── .githooks/                    pre-commit · pre-push
│
├── orchestrator/                 🟦 CFO opens to plan
│   ├── CLAUDE.md                 ✅ only in the orchestrator session
│   ├── start.ps1
│   ├── .claude/                  settings.json · agents/qa.md · skills/create-team/
│   ├── board.md  asks.md  access.md  decisions.md  notices.md
│   ├── resources/  plans/  prompts/  reports/
│   ├── qa/                       README.md · defects.md · minor-backlog.md
│   └── templates/                round-brief.md · qa-brief.md · resource-sheet.md
│
└── project/                      🟩 (start here) everyone opens daily; open this first after downloading
    ├── CLAUDE.md                 ✅ only in project sessions
    ├── start.ps1
    ├── .claude/                  settings.json · rules/ · skills/ (setup, claim-seat, new-skill,
    │                             refine-context, setup-chrome, add-env, share-file,
    │                             connect-tools)
    ├── docs/                     BUILD_PLAN.md · TEAM_CONTRACT.md · COMPANY.md (company profile)
    │                             · reference/ (company-wide documents)
    ├── agents/
    │   ├── seat-1/               CLAUDE.md · work/ · .env.example · .env.local*
    │   ├── seat-2/               same
    │   └── seat-3/               same
    └── shared/                   README.md (index) + files added with /share-file

* .env.local is created on each person's computer the first time Claude starts; never uploaded.
```

When the workspace's structure changes, update this tree in **every** `CLAUDE.md` (between the `file-tree` markers)
and the trees in `README.md`, so they all match.
<!-- file-tree:end -->

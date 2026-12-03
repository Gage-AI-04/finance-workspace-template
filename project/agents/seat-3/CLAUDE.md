---
name: "seat-3"
status: open
reserved-for: "Team member"
---

# Open seat 3

This seat is not claimed yet. To claim it, start a session in `project/` and type:

```
/claim-seat
```

Claude will ask your name and a few questions about your job, then turn this seat into your agent.

## GitHub sync (required)
This workspace is shared through GitHub across several computers. **Every file you create, edit, move or delete here
must reach GitHub before you finish your reply.** The hooks push automatically after every edit; for files made any
other way, run `bash "$(git rev-parse --show-toplevel)/scripts/sync-to-github.sh"`. Before ending a reply that
changed files, `git status -sb` must show nothing "ahead" or uncommitted. If a sync fails, stop and tell the user.
Only `private/` is never pushed. Full rules: the workspace `CLAUDE.md`.

## Skills
- `/add-env` (preloaded): saves a setting to this seat's `.env.local` without opening the file.
- `/share-file` (preloaded): gives the team a copy of a file from this seat's `work/`, in `project/shared/`.

## Local settings (.env.local)
This seat comes with a private `.env.local` in this folder, created on each computer when Claude starts: on this
computer only, never uploaded. Add to it with `/add-env`; never edit it by hand. Suggested names: `.env.example`.

<!-- file-tree:start -->
## Workspace file tree

**This file:** `project/agents/seat-3/CLAUDE.md (this seat's agent)`. Open seats are renamed to their person's name when claimed (`seat-2` → `dana`).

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

# <Project name>

## What this is
<One paragraph: what the finance team is producing here (for example: month-end close, AP/AR tracking, budget vs
actuals, cash forecasting). The scope is `docs/BUILD_PLAN.md`.>

## Start of every session: become this person's agent
Everyone opens Claude in this `project` folder; nobody opens their seat folder. So at the start of every session,
before the first answer:
1. Run `git config user.name`.
2. Find the `agents/*/CLAUDE.md` whose `owner` matches that name. Read it in full and act as that agent for the whole session: its mission, its folders, its "never" list, its skills.
3. Read `docs/COMPANY.md`: what the company is, what it does, and how its finance works. If it says `status: not filled`, the first `/claim-seat` fills it; mention that.
4. If none matches, the person has no seat yet: suggest `/setup`, then `/claim-seat`.
5. If the person asks to "use the `<name>` agent", read that agent's `CLAUDE.md` for that task only.

**Where this agent's files go.** Every new file goes in `agents/<agent>/work/` (subfolders are fine), unless a brief
or the person names another place. Skills go in `.claude/skills/<agent>-<skill>/`, settings in
`agents/<agent>/.env.local` via `/add-env`, reports where the brief says. Files for the team go in `shared/`, only
through `/share-file`. Never create or change files in another agent's seat, a shared file someone else owns, or
loose in `project/`. If a task seems to need that, stop and ask. Before saving, say the path you will use.

## GitHub sync (required)
This workspace is shared through GitHub across several computers. **Every file you create, edit, move or delete here
must reach GitHub before you finish your reply.** The hooks push automatically after every edit; for files made any
other way, run `bash "$(git rev-parse --show-toplevel)/scripts/sync-to-github.sh"`. Before ending a reply that
changed files, `git status -sb` must show nothing "ahead" or uncommitted. If a sync fails, stop and tell the user.
Only `private/` is never pushed. Full rules: the workspace `CLAUDE.md`.

## Commands
No build tools. The work is files. Useful commands, which Claude runs for you:
- See what changed: `git status`, `git log --oneline -10`
- Get the team's latest: `git pull` (also runs automatically at session start)
- Sync now: `bash ../scripts/sync-to-github.sh` (also runs automatically after every edit)

## Boundaries
- Nothing here sends money, approves payments, emails anyone outside the team or changes an outside system (bank, ERP, accounting software). Agents prepare files; people act on them.
- Every number traces to a source file. Missing data is shown as missing, never as zero.
- No passwords, account numbers or personal data in any synced file. Those go in `../private/`.

## Teams
Each agent has `agents/<team>/CLAUDE.md`. If you were started as an agent, read it and `docs/TEAM_CONTRACT.md` first.
Any agent can be called by anyone: say "use the `<team>` agent".

| Team | What it does | Owner | Folders it owns | Skills | Status |
| --- | --- | --- | --- | --- | --- |
| `seat-1` | Reserved for the CFO | - | - | - | open |
| `seat-2` | Team member | - | - | - | open |
| `seat-3` | Team member | - | - | - | open |

## Workspace commands
| Command | What it does |
| --- | --- |
| `/setup` | Run first after downloading: checks the computer, explains every command and how to use the workspace |
| `/claim-seat` | New here? Claims an open seat, interviews you, writes your agent, does a first task with you |
| `/new-skill` | Saves something you repeat as a one-word command, with its context document |
| `/refine-context <skill>` | Fixes or adds to the facts a skill relies on |
| `/setup-chrome` | Installs and connects Claude in Chrome |
| `/share-file` | Copies one of your files into `shared/` for the team, with you as its owner |
| `/connect-tools` | Connects Claude to your systems (Google Drive, Outlook, accounting software…). Only after a check that the workspace is private |
| `/add-env` | Saves a setting (ID, path, login) to your seat's private `.env.local`; secrets are typed in a hidden prompt |

Every skill is a folder in `.claude/skills/` with `SKILL.md` (steps) and `context.md` (facts). Personal skills are
named `<agent>-<what-it-does>` and anyone can run them.

## Scope
Modify only what your task or team file says you own. Never edit:
- another agent's seat folder `agents/<name>/` (including its `work/`);
- a file in `shared/` that another agent owns (see `shared/README.md`), or `shared/` at all except through `/share-file`;
- `docs/BUILD_PLAN.md` (the CFO's);
- `docs/COMPANY.md` and `docs/reference/` (the CFO's), except the first fill during `/claim-seat`. Others suggest changes under "To confirm" in `COMPANY.md`;
- `docs/TEAM_CONTRACT.md`, `.claude/settings.json` and `.claude/rules/` except through the orchestrator's `create-team` skill;
- the workspace commands in `.claude/skills/` (`setup`, `claim-seat`, `new-skill`, `refine-context`, `setup-chrome`, `add-env`, `share-file`, `connect-tools`) except their `context.md`, through `/refine-context`.

<!-- file-tree:start -->
## Workspace file tree

**This file:** `project/CLAUDE.md`. Open seats are renamed to their person's name when claimed (`seat-2` → `dana`).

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

# <Project name>

## What this is
<One paragraph: what the finance team is producing here (for example: month-end close, AP/AR tracking, budget vs
actuals, cash forecasting). The scope is `docs/BUILD_PLAN.md`.>

## Start of every session: become this person's agent
Everyone opens Claude in this `project` folder; nobody opens their seat folder. So at the start of every session,
before the first answer:
1. Run `git config user.name`.
2. Find the `agents/*/CLAUDE.md` whose `owner` matches that name. Read it in full and act as that agent for the whole session: its mission, its folders, its "never" list, its skills.
3. If none matches, the person has no seat yet: suggest `/setup`, then `/claim-seat`.
4. If the person asks to "use the `<name>` agent", read that agent's `CLAUDE.md` for that task only.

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
| `/add-env` | Saves a setting (ID, path, login) to your seat's private `.env.local`; secrets are typed in a hidden prompt |

Every skill is a folder in `.claude/skills/` with `SKILL.md` (steps) and `context.md` (facts). Personal skills are
named `<agent>-<what-it-does>` and anyone can run them.

## Scope
Modify only what your task or team file says you own. Never edit:
- another agent's seat folder `agents/<name>/` (including its `work/`);
- a file in `shared/` that another agent owns (see `shared/README.md`), or `shared/` at all except through `/share-file`;
- `docs/BUILD_PLAN.md` (the CFO's);
- `docs/TEAM_CONTRACT.md`, `.claude/settings.json` and `.claude/rules/` except through the orchestrator's `create-team` skill;
- the workspace commands in `.claude/skills/` (`setup`, `claim-seat`, `new-skill`, `refine-context`, `setup-chrome`, `add-env`, `share-file`) except their `context.md`, through `/refine-context`.

## Folders
```
project/
├── docs/BUILD_PLAN.md        the scope
├── docs/TEAM_CONTRACT.md     how every agent plans, proves and reports
├── agents/<name>/            one folder per person (open seats are agents/seat-<n>/)
│   ├── CLAUDE.md             their agent
│   ├── work/                 their working files
│   ├── .env.example          suggested setting names
│   └── .env.local            their private settings (never uploaded)
├── shared/                   team files, added with /share-file; owners in shared/README.md
├── .claude/skills/<skill>/   SKILL.md + context.md; each becomes /<skill>
├── .claude/agents/<name>.md  lets anyone call an agent
└── .claude/rules/            rules that load only for matching folders
```

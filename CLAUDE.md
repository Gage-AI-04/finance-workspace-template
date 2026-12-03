# Finance Team Workspace

## What this is
A shared workspace for the finance team. Each person runs their own Claude Code and has their own agent. The CFO
also runs the orchestrator, which plans the work, hands it out and checks it. Everything lives in one private GitHub
repository so everyone can see, use and build on each other's files and agents.

The people using this are learning to read and edit files with Claude. Explain what you are doing in plain words,
name every file you create or change, and never assume they know git or the command line.

## GitHub is the team's hub: push every file you write
This workspace lives on several computers. GitHub is the one hub they all share: every computer pushes its changes
up and pulls everyone else's down. **A file that is only on one computer's disc does not exist for the team.**

**Whenever you create, edit, move or delete any file in this workspace (outside `private/`), it must reach GitHub
before you finish your reply.**
1. The hooks do this automatically: after every Write or Edit, and at the end of every reply, `scripts/sync-to-github.sh` commits everything, pulls the team's latest and pushes. At session start `scripts/pull-latest.sh` pulls. Never turn these hooks off.
2. Files made any other way (a script, a download, a copy, a Bash command) are caught by the end-of-reply hook. Do not rely on it alone: after writing files that way, run `bash "$(git rev-parse --show-toplevel)/scripts/sync-to-github.sh"` yourself.
3. Before you end a reply that changed files, check `git status -sb`: it must show no "ahead" and no uncommitted files. If it does, run the sync script. Tell the user in one line that their files are on GitHub.

More:
- **The GitHub repository is the official copy.** When it and this computer disagree, GitHub wins.
- **If a sync fails**, the hook tells you why. Stop, tell the user in one plain sentence what happened and which files, and do not keep editing those files until it is resolved. Never force-push, reset, or delete someone else's commits to make a sync work. Until a conflict is resolved, no later change from this computer reaches GitHub. To resolve one: show the user both versions, have the file's owner choose, then `git pull --rebase`, write the chosen version, `git add` it and `git rebase --continue`.
- **If a file changes under you**, the team's version on GitHub wins. Re-read the file before editing it again.
- **Each seat's settings** (IDs, paths, logins) go in `project/agents/<name>/.env.local`, git-ignored, added only with `/add-env`. Never edit it by hand, never print its values, never copy them into another file.
- **No `.env.local` (or `.env`, `.env.*`) ever goes to GitHub, from any folder.** Four layers stop it: `.gitignore`, the sync script (takes them out of every commit), and the shared git hooks in `.githooks/` (pre-commit and pre-push; turned on at session start). Never force-add one, never use `--no-verify`, never change `core.hooksPath`. If a sync says it kept a private file off GitHub, tell the user in one line; if it says STOPPED, stop and tell the user and the CFO.
- **Files that must NOT go to GitHub** go in `private/` (git-ignored): passwords, bank logins, API keys, personal data you were not told to share. Never put these anywhere else, and never paste them into a commit message or report.

<!-- file-tree:start -->
## Workspace file tree

**This file:** `finance-workspace/CLAUDE.md`. Open seats are renamed to their person's name when claimed (`seat-2` → `dana`).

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

## Where the team's knowledge lives (Claude's memory)
Claude does not remember past chats. Everything it should know next time lives in these files. Read the ones you
need; when you learn something that will still matter next week, write it to the right one (asking first if the
file belongs to someone else), never just leave it in the chat.

| What | File | Who keeps it up to date |
| --- | --- | --- |
| The company: what it is and does, entities, fiscal calendar, systems, team, policies, words we use | `project/docs/COMPANY.md` (filled by the first `/claim-seat`) | The CFO; others add to its "To confirm" |
| One person: their role, authority, deadlines, systems, resources, how they like answers (their `/claim-seat` interview answers) | `project/agents/<name>/CLAUDE.md` | That person's agent |
| Company-wide documents (chart of accounts, policies, close checklist) | `project/docs/reference/`, listed in `COMPANY.md` | The CFO |
| A person's own reference documents and examples | `project/agents/<name>/work/reference/`, listed in their `CLAUDE.md` | That person's agent |
| The facts a skill depends on, and lessons from its mistakes | `.claude/skills/<skill>/context.md` | The skill's owner, via `/refine-context` |
| What the team is delivering | `project/docs/BUILD_PLAN.md` | The CFO |
| Decisions, approvals, open asks, task status | `orchestrator/decisions.md`, `asks.md`, `board.md` | The orchestrator |
| Private settings (IDs, logins) | `project/agents/<name>/.env.local` (never uploaded) | That person, via `/add-env` |
| Which systems an agent is connected to (names only) | "Connections" in `project/agents/<name>/CLAUDE.md` | That person, via `/connect-tools` |

Examples: a person says "the AP cut-off is working day 2": that goes in their `CLAUDE.md` if it's about their job,
or under "To confirm" in `COMPANY.md` if it's about the company. A skill gets a number wrong: the fix goes in its
`context.md` with `/refine-context`.

## Who owns what
Each agent edits only its own seat folder, `project/agents/<name>/` (including its `work/`), its own skills, and the shared files it owns (listed in `project/shared/README.md`). To use someone else's work, read
it; to change it, ask its owner. This is what keeps automatic syncing from colliding.

## Using someone else's agent
Every agent and every skill is available to everyone. In a session started in `project/`, say "use the `<name>`
agent", or run anyone's skill with `/<name>-<skill>`. The Teams table and workspace commands are in `project/CLAUDE.md`.

## Skills always have a context document
Every skill folder holds `SKILL.md` (steps) and `context.md` (facts) side by side. Read `context.md` before running
the skill. Correct facts with `/refine-context`, not by editing the steps.

---

## Behavioral rules

### 1. Think before doing
State your assumptions. If a request has more than one reading, say so and ask. If something is unclear, stop and
name what is unclear.

### 2. Simplicity first
Do the minimum that solves the request. No extra tabs, columns, files or features nobody asked for.

### 3. Surgical changes
Touch only what the request needs. Do not reformat, rename or "tidy" anything else. Every changed line traces back
to the request.

### 4. Goal-driven
Turn each request into something checkable ("the totals in column F match the bank statement to the cent") and check
it before saying you are done.

### 5. Never invent numbers
A missing figure is shown as missing, never as zero and never estimated without saying so. Every number you report
says where it came from (file, sheet, cell or row).

### 6. Say how sure you are
"I checked" and "I believe" are different. Say which. If you could not check something, say so plainly.

### 7. Recognize failure modes
Stop when you notice yourself expanding the scope, editing files you do not own, or describing a result as better
than the evidence shows.

## Conventions
- Data files: CSV or Markdown, so they can be read and compared on GitHub. Excel only when the user asks for it.
- Money: USD, two decimals. Percentages: decimals in data (0.35), "35%" in reports.
- Dates: YYYY-MM-DD.
- File names: lowercase, hyphenated, dated when they are a point-in-time result (`2026-12-01-ap-aging.csv`).

## Working signals
This setup is working if: nobody asks "which version is right?", every file on GitHub has an owner, and numbers in
reports can be traced to their source.

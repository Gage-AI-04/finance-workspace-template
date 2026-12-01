# Context: setup

Read before running `/setup`. The skill holds the steps; this file holds the facts. Refine with `/refine-context setup`.

## Purpose
Get a newly downloaded workspace working on this computer, connected to the team's GitHub hub, and make sure the
person knows every command and how the workspace is used, before they claim a seat.

## Fixes for failed checks
| Failed check | Fix |
| --- | --- |
| Git not installed | They run `winget install --id Git.Git -e --source winget` in PowerShell, close and reopen it, then start Claude again. Mac: `xcode-select --install`. |
| Not inside the workspace | They opened the wrong folder. Desktop app (Option A): start a new session, **Choose a folder to work in**, double-click `finance-workspace`, click `project` once, **Select Folder**. PowerShell (Option B): `cd` into `finance-workspace`, run `.\project\start.ps1`. |
| No GitHub connection, CFO | See "CFO: create the hub" below. |
| No GitHub connection, teammate | They need the CFO's GitHub address and `git clone <address>`; then start from the new folder. |
| Behind GitHub | Run `git pull --rebase`. Normally the start-of-session hook does this; if it keeps failing, tell the CFO. |
| No git name or email | Set them: `git config user.name "<Full Name>"`, `git config user.email "<email>"`. |
| `start.ps1` blocked by Windows | They run `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned` once. |

## CFO: create the hub (once)
1. Create an account at github.com, then a **new private repository** named `finance-workspace`, left empty.
2. In PowerShell, in the workspace folder:
   `git add -A`, then `git commit -m "Start from the finance workspace template"`, then
   `git remote add origin https://github.com/<account>/finance-workspace.git`, then `git push -u origin main`.
   The first push opens a browser to sign in to GitHub.
3. On GitHub: repository → Settings → Collaborators → Add people, for each teammate.
4. Send teammates the address `https://github.com/<account>/finance-workspace.git`.

## Two ways to start Claude (both fine; pick one)
| | Option A: Claude desktop app | Option B: PowerShell |
| --- | --- | --- |
| Your daily work | Code tab → **Choose a folder to work in** → `finance-workspace` → click `project` once → **Select Folder**. Next time, click `project` in the list. | `.\project\start.ps1` |
| CFO's orchestrator | Same, but choose `orchestrator` | `.\orchestrator\start.ps1` |
| Briefs from the CFO | Claude asks to open the `orchestrator` folder the first time: click **Allow** | Already allowed |

## Commands you type in PowerShell
| Command | What it does |
| --- | --- |
| `git clone <address>` | Downloads the team's workspace (once). |
| `.\project\start.ps1` | Option B: starts Claude for your own work. |
| `.\orchestrator\start.ps1` | Option B, CFO only: starts the orchestrator, which plans and checks the team's work. |

## Commands you type in Claude
| Command | What it does |
| --- | --- |
| `/setup` | This check-up and tour. Run it again any time something seems wrong. |
| `/claim-seat` | Claims an open seat: interviews you, writes your agent, does a first task with you. |
| `/new-skill` | Saves something you repeat as a one-word command, with its context document. |
| `/refine-context <skill>` | Fixes a fact a skill got wrong, or records something that changed. |
| `/setup-chrome` | Connects Claude to your Chrome browser so it can work in websites with you. |
| `/share-file` | Puts a copy of one of your files in the team's `shared/` folder, with you as its owner. |
| `/add-env` | Saves a setting (company ID, folder path, login) to your private `.env.local`, without opening the file. Passwords are typed in a hidden prompt Claude never sees. |
| `/<name>-<skill>` | Runs anyone's saved skill, for example `/dana-ap-aging`. |
| "use the `<name>` agent to …" | Borrows a teammate's agent. |
| `/chrome` | Built in: checks or changes the Chrome connection. |

## How to use this workspace
1. **GitHub is the team's hub.** Each computer has a copy; GitHub has the official one. Claude pulls everyone's latest work when you start, and pushes yours after every change. You never type git commands. A file that is only on your computer does not exist for the team.
2. **Your things:** your seat folder `project/agents/<you>/` (your agent, your `work/` files, your private settings), and skills named `<you>-…`. Read anything; ask the owner before changing someone else's.
3. **Where files go:** working files in `project/agents/<you>/work/`. Files for the team go in `project/shared/`, only with `/share-file`. Anything with passwords, account numbers or personal data in `private/`, which is never uploaded. Settings your agent needs (IDs, paths, logins) go in your seat's `.env.local` with `/add-env`; also never uploaded.
4. **Work in plain language.** Ask Claude to do the task. When you do something twice, save it with `/new-skill`. When a skill gets something wrong, `/refine-context`.
5. **Work from the CFO** arrives as a one-line paste like `Window ap-aging: read and follow orchestrator/prompts/...`. Paste it into your session; Claude does the task and writes a report the CFO's orchestrator checks.

## Permission prompts to expect
Claude Code asks before saving in the `.claude` folder (agents and skills live there), and the first time you open
the workspace it asks whether you trust the folder. Both are expected: choose **Yes**.

## Lessons
<None yet.>

## Change log
- 2026-12-01: created with the workspace template.

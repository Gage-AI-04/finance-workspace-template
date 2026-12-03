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
| No GitHub connection, teammate | They need the CFO's GitHub address and an accepted invite, then `git clone <address>`, and start from the new folder. |
| Connected to the template (`finance-workspace-template`), not the team's private repo | Wrong place: changes would go to the template. CFO: follow "CFO: create the hub". Anyone else: "Point a copy at the right repo" with the CFO's address, or clone the team's copy fresh. |
| Connected, but the repo is public | Tell them the team's copy must be private: GitHub → repository **Settings** → scroll to **Danger Zone** → **Change visibility** → **Private**. |
| Behind GitHub | Run `git pull --rebase`. Normally the start-of-session hook does this; if it keeps failing, tell the CFO. |
| No git name or email | Set them: `git config user.name "<Full Name>"`, `git config user.email "<email>"`. |
| `start.ps1` blocked by Windows | They run `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned` once. |

## CFO: create the hub (once)
Full steps with screens are in README section 2. In short:
1. Sign up at https://github.com/signup with her work email.
2. Easiest: open https://github.com/Gage-AI-04/finance-workspace-template (if it is private, Aidan invites her first), click **Use this template** → **Create a new repository**, name it `finance-workspace`, choose **Private**, **Create repository**. Then download that new one: `git clone https://github.com/<username>/finance-workspace.git`, and open its `project` folder.
3. Or, from a copy already on her computer: on GitHub **+** → **New repository**, name `finance-workspace`, **Private**, nothing else ticked. Then point the copy at it (below) and upload with `git add -A`, `git commit -m "Start the team workspace"`, `git push -u origin main`.
4. Invite teammates: repository → **Settings → Collaborators → Add people** → their GitHub username or email. They must click **Accept invitation** in the email.
5. Send teammates `https://github.com/<username>/finance-workspace.git`.
6. The first download or upload opens a browser to sign in to GitHub and **Authorize**; that one-time step connects the computer.
7. Optional: in the Claude app, **Settings → Connectors → GitHub → Connect**, so Claude can look at the repository page. The workspace does not need it.

## Point a copy at the right repo
For a copy that points at the template, at nothing, or at the wrong account. Run in the copy's top folder:
- See where it points: `git remote -v`
- Nothing there: `git remote add origin https://github.com/<username>/finance-workspace.git`
- Another address: `git remote set-url origin https://github.com/<username>/finance-workspace.git`
- Upload only if the new repo is empty: `git push -u origin main`. If it was made with the template button, do not push; clone the new one and work there instead.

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
| `/connect-tools` | Connects Claude to your systems (Google Drive, Outlook, accounting software and more), safest way first. Checks first that the workspace is private. |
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

# Finance Team Workspace

A shared Claude Code workspace for the finance team. It has **open seats**: each person claims one and Claude turns
it into their own agent. The CFO also runs an orchestrator that plans and checks the team's work.

**GitHub is the team's hub.** The workspace lives on everyone's computer, and GitHub holds the one official copy they
all share. Every file anyone adds or changes is pushed up automatically, and everyone else's work comes down when
they start. A file that is only on one computer does not exist for the team.

```
workspace/
├── CLAUDE.md          rules for every session (Claude reads it automatically)
├── orchestrator/      the CFO's planner: plans, briefs, reports, QA
├── project/           the team's work
│   ├── agents/        one folder per person (seat-1, seat-2, seat-3 until claimed):
│   │                  their agent, their work/ files, their private .env.local
│   ├── shared/        team files, added with /share-file
│   └── .claude/skills/  the slash commands, each with SKILL.md + context.md
├── scripts/           the automatic GitHub sync
└── private/           never uploaded; for passwords and personal data
```

---

## Quick start

1. Install Git and Claude Code (once, below).
2. CFO only: create the team's GitHub hub (once, below).
3. Download the workspace and open the **`project`** folder in Claude, either in the Claude desktop app
   (Option A) or with `.\project\start.ps1` in PowerShell (Option B). Both are below.
4. **Type `/setup`.** It checks your computer, explains every command and how to use the workspace, and tells you what to do next.
5. Type `/claim-seat` to get your own agent.

---

## 1. Install (everyone, once, about 10 minutes)

Everyone needs **Git** (it keeps the team's files in sync). Then pick how you'll use Claude: the **desktop app**
(Option A, point and click) or **Claude Code in PowerShell** (Option B, typed commands). You can install both.

Open **PowerShell** (Start menu → type "PowerShell" → Enter) and run each command, one at a time.

**Git** (everyone):
```powershell
winget install --id Git.Git -e --source winget
```

**Option A, the Claude desktop app:** download it from https://claude.ai/download, install it, sign in, and click
the **Code** tab (the `</>` icon at the top left).

**Option B, Claude Code in PowerShell:**
```powershell
irm https://claude.ai/install.ps1 | iex
```

Close PowerShell and open it again, then check (each prints a version number; the second only for Option B):
```powershell
git --version
```
```powershell
claude --version
```

You need a Claude Pro, Max, Team or Enterprise account. The first time, a browser opens to sign in.

On a Mac: `xcode-select --install` for Git, and `curl -fsSL https://claude.ai/install.sh | bash` for Claude Code.

## 2. CFO only: create the team's hub (once)

1. Create an account at github.com, then a **new private repository** named `finance-workspace`. Leave it empty (no README, no .gitignore).
2. In PowerShell, go to this template folder and push it:
   ```powershell
   git add -A
   git commit -m "Start from the finance workspace template"
   git remote add origin https://github.com/<your-account>/finance-workspace.git
   git push -u origin main
   ```
   The first push opens a browser to sign in to GitHub.
3. Invite your teammates: repository → **Settings → Collaborators → Add people**. Send them the address `https://github.com/<your-account>/finance-workspace.git`.
4. Fill in `project/docs/BUILD_PLAN.md`, or ask the orchestrator to help you write it.

`/setup` walks you through these same steps if you run it before the hub exists.

## 3. Everyone: download and start

1. Accept the GitHub invite in your email (the CFO skips this).
2. Download the workspace (the CFO already has it):
   ```powershell
   git clone https://github.com/<cfo-account>/finance-workspace.git
   ```
3. Open the **`project`** folder in Claude, using either option.

### Option A: the Claude desktop app
1. Open the Claude app and click the **Code** tab.
2. Click **Choose a folder to work in** in the middle of the screen (or **Choose folder** at the bottom, next to **This computer**).
3. In the file window, find the folder you downloaded, `finance-workspace` (usually in `C:\Users\<your name>\`), and double-click it. You'll see two folders:
   ```
   finance-workspace/
   ├── orchestrator/
   └── project/      ← this one
   ```
4. Click **`project`** once, then click **Select Folder**. Don't double-click into it.
5. Leave **This computer** as it is.
6. If Claude asks whether you trust this folder, click **Yes / Trust**.
7. In the **Describe a task or ask a question** box, type **`/setup`** and press Enter.

Next time, `project` appears in the list in the middle of the screen: just click it.

Task instructions from the CFO live in the `orchestrator` folder beside `project`. When you paste one in, Claude asks
permission to read and write there: click **Allow**.

### Option B: PowerShell
```powershell
cd finance-workspace
```
```powershell
.\project\start.ps1
```
This opens Claude in `project/` and lets it use the `orchestrator` folder too, without asking. Claude asks whether
you trust this folder: choose **Yes**. Then type **`/setup`**.

If Windows says the script "cannot be loaded because running scripts is disabled", run this once and try again:
```powershell
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
```

### CFO: opening the orchestrator
Same as above, but choose the **`orchestrator`** folder (Option A) or run `.\orchestrator\start.ps1` (Option B). In
the desktop app, allow it when it asks to read the `project` folder.

---

## What to expect

### `/setup` (5 minutes, first thing)
1. **Checks your computer**, showing a ✅/❌ table: Git installed, inside the workspace, connected to the team's GitHub, up to date, Git knows your name and email, seat claimed.
2. **Fixes what's missing.** For example, it asks your name and email and sets them so your changes are labelled as yours. If you're the CFO and the hub doesn't exist yet, it walks you through creating it.
3. **Explains every command**: what you type in PowerShell and what you type in Claude, and what each does.
4. **Explains how to use the workspace**: GitHub as the hub, your folders, where files go, saving skills, and how work from the CFO arrives.
5. **Tells you the next step**, usually `/claim-seat`.

Run `/setup` again any time something seems wrong.

### `/claim-seat` (about 30 minutes)
1. Asks your name and email, then takes an open seat (the CFO gets seat 1; everyone else gets the next free one).
2. Asks nine questions, one at a time: your role, how comfortable you are with files and AI, a normal week, what takes the most time, the systems and files you use, who you work with, what Claude must never do, how you like answers, and two starter tasks.
3. Writes your agent: renames `agents/seat-<n>` to `agents/<your-name>`, fills in its `CLAUDE.md` (your `work/` folder and private settings come with the seat), and puts you in the Teams table. **Each file goes to GitHub as it's saved.**
4. **Claude Code asks permission** to save one file in the `.claude` folder (it lets teammates call your agent): choose **Yes**.
5. Reads your agent's mission back to you and fixes anything wrong.
6. Does your first starter task with you, if you have the files, and offers to save it as a skill.
7. Shows you the other commands. Tell the CFO when you're done.

### `/new-skill` (10 minutes)
Turns something you do repeatedly into a one-word command, `/<your-name>-<task>`. Claude asks what the task is and
what has to be known to do it right. It **asks permission to save** (choose **Yes**) and writes two files side by
side: `SKILL.md` (the steps) and `context.md` (the facts: definitions, where files are, rules, lessons). Then it runs
the skill once with you. Teammates can use it too.

### `/refine-context <skill>` (5 minutes)
When a skill gets something wrong, or a fact changes, tell Claude what was wrong. It updates that skill's `context.md`
(the facts, not the steps), adds a dated line to its change log, shows you before and after, and can rerun the skill
to prove the fix.

### `/setup-chrome` (10 minutes, optional)
Connects Claude to your Chrome browser so it can work in websites with you: installing the extension, signing in,
connecting with `/chrome`, and a test page. Needs a Pro, Max, Ultra, Team or Enterprise plan. **Safety rules:** you
sign in to sites yourself; Claude never types passwords or account numbers, and never pays, approves or submits
anything without your yes.

### `/add-env` (2 minutes, whenever you need it)
Every seat comes preloaded with its own private settings file, `project/agents/<you>/.env.local` (created on each
computer when Claude starts), and with `/add-env`, for things your agent needs: your
QuickBooks company ID, the folder your downloads land in, a portal login. It stays on your computer and is **never
uploaded**. You never open it; `/add-env` adds to it:
- **Not secret** (an ID, a folder path): tell Claude the name and value, and it saves it.
- **Secret** (a password, key, PIN, account number): Claude does *not* take it in chat. It gives you one line to run in a separate PowerShell window, which asks for the value and hides it as you type:
  ```powershell
  .\scripts\add-env.ps1 -Seat <you> -Name BANK_PORTAL_PASSWORD
  ```
Claude then confirms the name is saved (it shows names, never values). Suggested names are in `.env.example` in your
seat folder. On a second computer, add your settings again there.

### Every day
- Open the `project` folder: click it in the desktop app's Code tab (Option A), or run `.\project\start.ps1` (Option B). Claude pulls the team's latest from GitHub.
- Work in plain language. Every change you and Claude make is pushed to GitHub automatically, and Claude tells you when your files are up.
- Borrow a teammate's work: "use the `<name>` agent to …", or run their skill with `/<name>-<skill>`.
- Your working files go in `project/agents/<you>/work/`. To give the team a file, use `/share-file`; it goes in `project/shared/` with you as its owner. **Anything with passwords, account numbers or personal data goes in `private/`**, which is never uploaded.

### The CFO's orchestrator
The CFO opens the `orchestrator` folder in the desktop app, or runs `.\orchestrator\start.ps1`. Each session it:
1. Reads the build plan, the task board, open requests and decisions, then tells the CFO what needs her.
2. Before a new phase, lists every report, access and decision the phase needs and asks for what's missing in one batch.
3. Plans the work, splits it into tasks, and writes a brief for each person's agent. Briefs reach teammates through GitHub.
4. Gives the CFO one line per task to hand out, like:
   ```
   Window ap-aging: read and follow orchestrator/prompts/month-end/round-1/ap-aging.md
   ```
   The teammate pastes it into their `project` session. Their agent does the task and writes a report.
5. Has a read-only reviewer check each report against the brief before it's accepted. A task that fails gets at most two fix rounds, then goes back to the CFO.

---

## The commands

| Type this | Where | What it does |
| --- | --- | --- |
| Open the `project` folder | Desktop app, Code tab | Starts Claude for your work, every day (Option A) |
| `.\project\start.ps1` | PowerShell | The same, from PowerShell (Option B) |
| Open the `orchestrator` folder, or `.\orchestrator\start.ps1` | Desktop app or PowerShell | CFO only: starts the orchestrator |
| `/setup` | Claude | Checks your computer, explains every command and how to use the workspace |
| `/claim-seat` | Claude | Claims an open seat and sets up your agent |
| `/new-skill` | Claude | Saves something you repeat as a one-word command |
| `/refine-context <skill>` | Claude | Fixes or adds to the facts a skill relies on |
| `/setup-chrome` | Claude | Connects Claude to Chrome |
| `/share-file` | Claude | Puts a copy of one of your files in `shared/` for the team |
| `/add-env` | Claude | Saves a setting to your private `.env.local` without opening it |
| `.\scripts\add-env.ps1 -Seat <you> -Name <NAME>` | PowerShell | Saves a password or key, hidden as you type |
| `/<name>-<skill>` | Claude | Runs anyone's saved skill |
| `use the <name> agent to …` | Claude | Borrows a teammate's agent |

## How skills work
Every skill is a folder in `project/.claude/skills/` with two files side by side:
- **`SKILL.md`**, the steps. Its first line tells Claude to read the context document.
- **`context.md`**, the facts: definitions, where the files are, rules, lessons from mistakes.

Skills live in a protected folder, so Claude asks permission before saving or changing one. Choose **Yes**. When a
skill gets something wrong you almost never change the steps: run `/refine-context <skill>` and the fix goes in its
`context.md`.

## Rules that keep this working
- **Edit only your own things:** your seat folder `project/agents/<you>/` (including `work/`), skills starting with your name, and shared files you own. Read anything; ask the owner before changing theirs.
- **Never put passwords, bank details or personal data in an uploaded file.** Use `private/`.
- **If Claude says a sync failed**, stop and tell the CFO.

---

## Troubleshooting

| What you see | What to do |
| --- | --- |
| `git` or `claude` is "not recognized" | Close PowerShell and open it again. If it persists, rerun the install command. |
| `start.ps1 cannot be loaded because running scripts is disabled` | Run `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned` once, then try again. |
| The slash commands don't appear when you type `/` | You opened the wrong folder. Start a new session and pick **`project`** (Option A), or run `.\project\start.ps1` from the workspace folder (Option B). |
| Desktop app: the folder window doesn't show `project` | Double-click into `finance-workspace` first; `project` is inside it. |
| Desktop app: Claude asks to access the `orchestrator` folder | Expected when you paste a task from the CFO. Click **Allow**. |
| Claude asks to trust the folder, or to save in `.claude` | Expected. Choose **Yes**. |
| "someone else changed the same file" | You and a teammate edited the same file. Your version is saved on your computer but not uploaded. Stop and tell the CFO, who decides which version to keep. Until then, nothing else from your computer is uploaded either. |
| "push failed" | Usually no internet or GitHub sign-in expired. Your changes are saved; they upload with the next change. If it repeats, run `/setup`. |
| "Could not pull the latest files" at start | Run `/setup`; it shows what's wrong. Don't edit files until it's fixed. |
| A teammate's agent or skill isn't there | They may not have finished, or your copy is behind. Start a new session (that pulls the latest), or run `/setup`. |
| `/add-env` says "No seat folder" | Claim your seat first with `/claim-seat`, then use your agent's name (for example `-Seat dana`). |
| `/setup-chrome` can't connect | Check the plan requirement above, that you signed in to Claude Code with `/login`, and run `/chrome` to reconnect. |

## How the sync works

`.claude/settings.json` (in the root, `orchestrator/` and `project/`) runs three hooks, and every `CLAUDE.md` tells
Claude to confirm your files reached GitHub before it finishes a reply:

| When | Script | What it does |
| --- | --- | --- |
| A session starts | `scripts/pull-latest.sh` | Gets the team's latest files from GitHub |
| Claude writes or edits a file | `scripts/sync-to-github.sh` | Commits, pulls the latest, pushes |
| Claude finishes a reply | `scripts/sync-to-github.sh` | Catches anything else that changed |

**`.env.local` files never reach GitHub**, from any folder, four ways: `.gitignore` ignores them; the sync script
takes them out of every commit; a shared pre-commit hook (`.githooks/pre-commit`) refuses any commit containing one;
and a pre-push hook (`.githooks/pre-push`) refuses to push any commit that has one, even if it was forced in. The
hooks switch on by themselves at the start of every session. `.env.example` files (names only) do upload.

If two people change the same file at the same time, the sync stops, keeps your change on your computer, and Claude
tells you. That is why each person edits only their own things.

## CFO: check it once before the team starts

Not yet tested by a real person: the permission prompts when saving in `.claude`, the first push to github.com, and
an interactive `/claim-seat`. In a test GitHub repo, run `/setup`, `/claim-seat`, `/new-skill` and
`/refine-context` once, and confirm each change appears on GitHub.

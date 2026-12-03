# Finance Team Workspace

A shared Claude Code workspace for the finance team. It has **open seats**: each person claims one and Claude turns
it into their own agent. The CFO also runs an orchestrator that plans and checks the team's work.

**GitHub is the team's hub.** The workspace lives on everyone's computer, and GitHub holds the one official copy they
all share. Every file anyone adds or changes is pushed up automatically, and everyone else's work comes down when
they start. A file that is only on one computer does not exist for the team.

```
finance-workspace/
├── CLAUDE.md          rules for every session (Claude reads it automatically)
├── orchestrator/      the CFO's planner: plans, briefs, reports, QA
├── project/           (start here) the team's work: open this folder in Claude first
│   ├── agents/        one folder per person (seat-1, seat-2, seat-3 until claimed):
│   │                  their agent, their work/ files, their private .env.local
│   ├── shared/        team files, added with /share-file
│   └── .claude/skills/  the slash commands, each with SKILL.md + context.md
├── scripts/           the automatic GitHub sync
└── private/           never uploaded; for passwords and personal data
```

New to this? Read **Understanding the workspace** below. It explains every folder, which one to open, and how
Claude knows who you are.

**Contents**
- Quick start
- 1. Install (everyone)
- 2. CFO only: create the team's private hub (GitHub account, private copy, inviting people, connecting GitHub, pointing a copy at the right place)
- 3. Everyone: download and start (desktop app or PowerShell)
- Understanding the workspace (every file explained, and the common questions)
- What to expect (each command, step by step)
- The commands · How skills work · Rules · Troubleshooting · How the sync works

---

## Quick start

1. Install Git and Claude Code (once, below).
2. CFO only: create the team's private GitHub hub and invite the team (once, below).
3. Download the workspace and open the **`project`** folder **(start here)** in Claude, either in the Claude desktop app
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

## 2. CFO only: create the team's private hub (once, about 15 minutes)

GitHub is a website that keeps the team's shared folder online, privately. Accounts are free, and a free account can
have private folders ("repositories") with as many invited people as you need.

### 2a. Create your GitHub account
1. Go to https://github.com/signup and sign up with your work email.
2. Choose a username, for example `jane-finance`. Your team's address will include it.

### 2b. Create the team's private copy
**Easiest: the template button (no typing).**
1. Open the template: https://github.com/Gage-AI-04/finance-workspace-template. If it has been made private, ask Aidan to invite you to it first.
2. Click the green **Use this template** button → **Create a new repository**.
3. **Owner:** your username. **Repository name:** `finance-workspace`.
4. Choose **Private**. This matters: the team's copy will hold real financial work.
5. Click **Create repository**. Your team's address is now `https://github.com/<your-username>/finance-workspace`.

**Or, from a copy already on your computer** (for example the template folder Aidan gave you):
1. On GitHub, click **+** (top right) → **New repository**. Name it `finance-workspace`, choose **Private**, and leave everything else empty (no README, no .gitignore, no license). Click **Create repository**.
2. Point your copy at it and upload. See **"Point a copy at the new private repo"** below.

### 2c. Invite your teammates
1. On your repository page, click **Settings** (top bar) → **Collaborators** (left side) → **Add people**.
2. Type each teammate's GitHub username or email, then click **Add**. They get an email invite.
3. Each teammate opens the email and clicks **Accept invitation**. Until they accept, they can't download it.
4. Send them the address: `https://github.com/<your-username>/finance-workspace.git`.

To remove someone later, go to the same page and click **Remove** next to their name.

### 2d. Connect GitHub to your computer (happens on its own)
The first time anyone downloads or uploads, a browser window opens asking them to sign in to GitHub and **Authorize**
it. Click **Sign in with your browser**, sign in, and approve. That one-time step is what lets the automatic upload work.
After it, nothing more is needed.

### 2e. Optional: connect GitHub in the Claude app's connectors
The workspace doesn't need this; the automatic upload works without it. It lets Claude look at your GitHub
repository's page, history and settings when you ask questions about them.
1. In the Claude app, click your name (bottom left) → **Settings** → **Connectors**.
2. Find **GitHub** → **Connect**, sign in to GitHub and approve access to `finance-workspace`.

If you don't see GitHub there, skip this step.

### 2f. Fill in the team plan
Fill in `project/docs/BUILD_PLAN.md` (a few sentences about what the team must deliver), or ask the orchestrator to
help you write it.

`/setup` walks you through these steps if you run it before the hub exists.

### Point a copy at the new private repo

Every copy of the workspace remembers one online address that it uploads to and downloads from. If you have a copy
pointing at the wrong place, change it. For example: you downloaded the public template, or you have a folder
from Aidan, and you now want it to use the team's private repo.

1. Open PowerShell in the copy's top folder (the one holding `orchestrator` and `project`):
   ```powershell
   cd C:\path\to\finance-workspace
   ```
2. See where it points now:
   ```powershell
   git remote -v
   ```
3. **If it says "No such remote" or shows nothing**, add the new address:
   ```powershell
   git remote add origin https://github.com/<your-username>/finance-workspace.git
   ```
   **If it shows another address**, replace it:
   ```powershell
   git remote set-url origin https://github.com/<your-username>/finance-workspace.git
   ```
4. Check it changed:
   ```powershell
   git remote -v
   ```
5. Upload. **Only if the new repository is empty** (made with **New repository**, not the template button):
   ```powershell
   git add -A
   git commit -m "Start the team workspace"
   git push -u origin main
   ```
   If the new repository was made with the **template button**, don't push this copy into it. The two have separate
   histories and GitHub will refuse. Download the new one instead (section 3) and work in that.

After this, every upload from that copy goes to the private repo. Run `/setup` to confirm: "Connected to the
team's GitHub" should show the new address.

**Making the template itself private (Aidan):**
```powershell
gh repo edit Gage-AI-04/finance-workspace-template --visibility private --accept-visibility-change-consequences
```
After that, only people invited to the template (repo → Settings → Collaborators) can see it or use its button.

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
   └── project/      ← this one (start here)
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

## Understanding the workspace

This section explains every folder and file, which one to open, and the questions people usually ask when they first
see the layout. You don't need to memorise it. Come back to it when something is confusing.

### First, the one idea that explains everything

Claude does not remember yesterday. Every time you start it, it begins blank. It only knows two things: what you type,
and **what is written in files in the folder**. So the files *are* Claude's memory. Everything in this workspace is a
way of writing things down so Claude knows them every time.

### The building blocks: what each kind of file is

| File | Think of it as | What it does | When Claude reads it |
| --- | --- | --- | --- |
| `CLAUDE.md` | The **employee handbook** | Standing instructions: rules, who's who, where things go | Automatically, at the start of every session (see "How the instruction files load" below) |
| `SKILL.md` | A **recipe card** | The steps for one task. Each one becomes a command you type, like `/new-skill` | When you type its command |
| `context.md` | The **notes clipped to the recipe** | The facts the steps depend on: where files are, definitions, rules, lessons from mistakes | Every time its skill runs (every recipe says "read this first") |
| `.env.local` | A **locked drawer** | Your private settings: IDs, folder paths, logins | Only when a task needs one value. Never uploaded |
| `.env.example` | The **label on the drawer** | Suggested setting names, with no values | Rarely; it's a hint for `/add-env` |
| `.claude/settings.json` | **Office policy** | What Claude may do without asking, what it may never do, and the automatic upload | Only from the folder you open |
| `.claude/rules/*.md` | **Sticky notes on certain drawers** | Extra rules that apply only to files in certain folders | When Claude touches files in those folders |
| `README.md` | **The guide for people** | Explains things to humans (like this file) | Claude doesn't load it automatically |
| `scripts/` and `.githooks/` | **The machinery behind the scenes** | Uploading, downloading, saving settings, blocking private files | They run on their own; you never open them |

**Why a skill has two files.** The steps of a task rarely change. The facts change all the time: a new file
location, a new rule, a mistake you don't want repeated. Keeping them apart means that when a skill gets something
wrong, you don't rewrite the recipe. You add a line to its notes with `/refine-context`. A skill looks like this:

```
project/.claude/skills/
└── dana-ap-aging/           ← the folder name becomes the command /dana-ap-aging
    ├── SKILL.md             ← the steps:  "1. Open the AP aging CSV. 2. Keep rows over 60 days. 3. Total by vendor."
    └── context.md           ← the facts:  "Source: QuickBooks export in Dana's work folder.
                                            Lesson 2026-12-08: leave credit memos out of the total."
```

### The full file structure, with notes

Every file in the workspace, and what it's for.

```
finance-workspace/                          the whole workspace. Don't open this top folder in Claude.
│
├── README.md                               this guide, for people
├── CLAUDE.md                               ✅ shared rules, loaded in EVERY session (GitHub, privacy, behavior)
├── .gitignore                              the list of things that are never uploaded
├── .gitattributes                          keeps files the same on Windows and Mac (behind the scenes)
├── .claude/
│   └── settings.json                       ⚙️ only used if someone opens this top folder by mistake
├── .githooks/
│   ├── pre-commit                          refuses any save that contains a .env file
│   └── pre-push                            refuses any upload that contains a .env file
├── scripts/
│   ├── sync-to-github.sh                   uploads your changes; runs after every change Claude makes
│   ├── pull-latest.sh                      downloads the team's changes when a session starts;
│   │                                       also creates each seat's .env.local if it's missing
│   ├── add-env.ps1                         writes settings into .env.local (what /add-env uses)
│   ├── env-guard.sh                        spots .env files so they're never uploaded
│   └── check-private-hub.sh                the safety check /connect-tools runs first: private repo, private files protected
├── private/
│   └── README.md                           everything else in private/ stays on your computer, never uploaded
│
├── orchestrator/                           🟦 the CFO's planning assistant. Only the CFO opens it, only to plan.
│   ├── CLAUDE.md                           ✅ its job description: "you are the project manager"
│   ├── start.ps1                           opens it from PowerShell (Option B)
│   ├── board.md                            every task and where it stands
│   ├── asks.md                             what the planner needs from the CFO
│   ├── access.md                           every report and login the work needs, and whether we have it
│   ├── decisions.md                        the CFO's decisions and approvals, in her words
│   ├── notices.md                          news every agent must read before and during a task
│   ├── resources/README.md                 → one file per phase: everything that phase needs
│   ├── plans/README.md                     → one plan per project, with what changed and why
│   ├── prompts/README.md                   → the task instructions ("briefs") it writes for each person
│   ├── reports/README.md                   → where each person's Claude writes back when a task is done
│   ├── qa/
│   │   ├── README.md                       → the checker's verdict on each task
│   │   ├── defects.md                      mistakes that happened, and what was changed so they don't repeat
│   │   └── minor-backlog.md                small issues found in checks, carried into the next round
│   ├── templates/
│   │   ├── round-brief.md                  the form for a task brief
│   │   ├── qa-brief.md                     the form for a check
│   │   └── resource-sheet.md               the form for "what does this phase need?"
│   └── .claude/
│       ├── settings.json                   ⚙️ its automatic upload + permissions
│       ├── agents/qa.md                    the checker: reviews work, can't change anything
│       └── skills/create-team/             the planner's tool for adding a new agent
│           ├── SKILL.md
│           └── context.md
│
└── project/                                🟩 (start here) everyone opens this, every day. Open this first after downloading.
    ├── CLAUDE.md                           ✅ the "receptionist": works out who you are, loads your agent,
    │                                          says where files go, lists the team and the commands
    ├── start.ps1                           opens it from PowerShell (Option B)
    ├── docs/
    │   ├── BUILD_PLAN.md                   what the team is delivering. The CFO writes it.
    │   ├── TEAM_CONTRACT.md                how every agent plans, proves and reports its work
    │   ├── COMPANY.md                      ✅📄 the company profile: what the company is and does, entities,
    │   │                                   fiscal calendar, systems, team, policies, words we use.
    │   │                                   Filled by the first /claim-seat; every agent reads it every session.
    │   └── reference/                      company-wide documents (chart of accounts, policies, org chart,
    │       └── README.md                   close checklist). Never anything private.
    │
    ├── agents/                             one folder ("seat") per person: everything about them lives here
    │   ├── README.md
    │   ├── seat-1/                         open seat, reserved for the CFO
    │   │   ├── CLAUDE.md                   📄 the person's agent ("ID card"). Says "open seat" until claimed.
    │   │   ├── work/
    │   │   │   └── README.md               their working files go in this folder
    │   │   ├── .env.example                suggested setting names, no values (uploaded)
    │   │   └── .env.local *                their private settings (this computer only, never uploaded)
    │   ├── seat-2/                         open seat, same contents
    │   └── seat-3/                         open seat, same contents
    │
    ├── shared/                             files the whole team uses
    │   └── README.md                       the index: file · owner · what it is · last shared
    │
    └── .claude/
        ├── settings.json                   ⚙️ the automatic upload + permissions for everyone's daily sessions
        ├── rules/
        │   ├── finance-data.md             rules for files in work/ and shared/: never invent numbers,
        │   │                               never change a source file, missing stays missing
        │   └── skills.md                   rules for skills: every skill needs a context.md
        └── skills/                         the commands. Each folder = one /command, each has SKILL.md + context.md
            ├── setup/                      /setup           the first thing anyone runs
            ├── claim-seat/                 /claim-seat      claims a seat and builds your agent
            │   └── agent-template.md                        the layout every agent's CLAUDE.md follows
            ├── new-skill/                  /new-skill       saves a task you repeat as a command
            ├── refine-context/             /refine-context  corrects the facts a skill relies on
            ├── setup-chrome/               /setup-chrome    connects Claude to your Chrome browser
            ├── add-env/                    /add-env         saves a setting to your .env.local (preloaded in every seat)
            ├── share-file/                 /share-file      puts a copy of your file in shared/ (preloaded in every seat)
            └── connect-tools/              /connect-tools   connects Claude to your systems, after the safety check
```

**What the marks mean**
- ✅ **Loaded automatically:** Claude reads it at the start of the session without being told.
- 📄 **Read on purpose:** Claude reads your seat's `CLAUDE.md` because `project/CLAUDE.md` tells it to (see "How does it know who I am?").
- ⚙️ **Settings:** read only from the folder you open (see "Settings and commands work differently").
- `*` **`.env.local` is not in what you download.** It's created on each person's computer the first time Claude starts there.
- 🟦 / 🟩 **The two folders people open.** 🟩 is the one everybody uses.

**Folders that look empty** (`plans/`, `prompts/`, `reports/` and others) only hold a `README.md` at first. They fill
up as the CFO's planner starts handing out work.

### Two names for the same folder

The template is called `finance-workspace-template`. When the CFO makes the team's copy, it's called
`finance-workspace`. **Same contents, different name.** Everywhere in this guide, `finance-workspace` means your
team's copy.

### Which folder do I open?

| Who | Opens | What for |
| --- | --- | --- |
| Everyone, including the CFO for her own work | **`project`** (start here) | `/setup`, `/claim-seat`, daily work, skills |
| The CFO only, when planning | **`orchestrator`**, as a second, separate session | Planning tasks, writing briefs, checking reports |
| Nobody | the top `finance-workspace` folder | It has no commands; nothing works properly from there |
| Nobody | a seat folder like `agents/dana` | A seat is a person's "ID card". Claude reads it for you. |

### "Do people start as the orchestrator, then open their seat after setup?"

**No.** Nobody starts as the orchestrator, and nobody ever opens their seat folder.

- Everyone opens **`project`**, on day one and every day after.
- On day one you type `/setup`, then `/claim-seat`. That turns an open seat into *your* seat. You're still in the same `project` session; only the files changed.
- From then on, every time you open `project`, Claude recognises you and works as your agent.
- The **orchestrator** is a separate planning assistant, only for the CFO, only when she's planning the team's work. She opens it in a second session and keeps her own `project` session for her own work.

### "If everyone opens `project`, how is work kept separate?"

Two things keep it separate.

**1. Everyone opens their own copy, on their own computer.** Nobody shares a live folder. GitHub (the private online
folder) is the post office between the copies:

```
Dana's computer                   GitHub                    Sam's computer
finance-workspace/                (the official copy)       finance-workspace/
└── project/   ◀── Dana opens        ▲      │               └── project/   ◀── Sam opens
                   her copy          │      │                                 his copy
         saves go up ────────────────┘      └──────────── everyone's work comes down
```

**2. Every file belongs to one person, and the folder shows whose it is.** The whole team can *see* everything (that's
the point of a shared hub), but each person only *changes* their own things:

```
project/
├── agents/
│   ├── dana/          ← only Dana's Claude changes anything in here
│   └── sam/           ← only Sam's Claude changes anything in here
├── shared/            ← each file has one owner, listed in shared/README.md
└── .claude/skills/
    ├── dana-ap-aging/ ← everyone can run it; only Dana changes it
    └── sam-bank-rec/  ← everyone can run it; only Sam changes it
```

### "Everyone uses the same `CLAUDE.md`. How does it know who I am?"

`project/CLAUDE.md` is the same for everybody. It works like a **receptionist**. Its first job is to work out who
walked in:

1. Each computer's Git (the tool that does the uploading) knows its person's name. `/setup` sets it on day one, for example "Dana Smith".
2. At the start of every session, Claude checks that name.
3. It finds the seat whose `owner` is "Dana Smith", reads that seat's `CLAUDE.md`, and works as Dana's agent for the whole session. It also reads the company profile, `docs/COMPANY.md`, so it knows what the company is and how its finance works.
4. If no seat matches, it suggests `/setup`, then `/claim-seat`.

```
project/CLAUDE.md (same for everyone)       agents/dana/CLAUDE.md (Dana's only)
───────────────────────────────────         ─────────────────────────────────
"Check the name → Dana Smith"       ──▶     owner: "Dana Smith"
"Load her agent. Act as her."               Mission: AP coding, vendor recs…
                                            Never: touch payroll files
                                            Files go in: agents/dana/work/
```

**One catch:** identity comes from the computer. If two people share one computer *and* one Windows login, Claude
thinks they're the same person. Each person needs their own computer or their own login.

### "Once it knows who I am, does it only create files in my space?"

Yes. The rule in `project/CLAUDE.md` says:

- **Your new files go in your seat:** `project/agents/<you>/work/`. Claude tells you the path before it saves.
- **Files for the team go in `project/shared/`**, only through `/share-file`.
- **Your skills** go in `.claude/skills/<you>-<task>/`. **Your settings** go in your seat's `.env.local`, through `/add-env`.
- **Never:** another person's seat, a shared file someone else owns, or loose files dropped in `project/`. If a task seems to need that, Claude stops and asks.

In testing, asked to "make a checklist", Claude saved it in the person's own `work/` folder. Asked to edit a
teammate's file, it refused and asked first.

**Honest limit:** this is an instruction Claude follows, not a lock. If someone insists ("yes, edit Sam's file"),
Claude will do it. If two people change the same file at the same moment, the upload stops and asks which version
to keep. That's why the rule is: only change your own things.

### "Where do my interview answers go? Will Claude remember them?"

Yes. Claude doesn't remember past chats, so everything it should know is saved in files it reads at the start of
every session:

| Your answers about… | Saved in | Read |
| --- | --- | --- |
| **The company** (first person only) | `project/docs/COMPANY.md`, the company profile, one copy shared by everyone | Every session, by every agent and by the CFO's planner |
| **Your role**, authority, deadlines, systems, resources, how you like answers | Your agent file, `project/agents/<you>/CLAUDE.md`, in "My company", "My role", "What I help with", "Resources" and the other sections | Every one of your sessions (the receptionist loads it), and whenever a teammate borrows your agent |
| **Documents** you shared | `project/docs/reference/` (company-wide) or `project/agents/<you>/work/reference/` (yours) | Whenever a task needs them; each is listed in the profile or your agent file |

**Why the company answers aren't copied into everyone's file:** one shared profile means one place to fix a mistake.
Three copies would drift apart. Your agent file keeps a short "what matters for my role" list and points to the
full profile.

**Learning more later:** when you tell Claude something new and lasting ("our AP cut-off is working day 2"), it
saves it to the right file, asking first: your agent file if it's about your job, or the profile's "To confirm" list
if it's about the company. The top `CLAUDE.md` has a map of where each kind of information lives.

### "Why does my work folder live inside my seat?"

So everything about one person is in one place: their agent, their files and their private settings.

```
agents/dana/
├── CLAUDE.md        her agent (who she is, what she does, what it must never do)
├── work/            her files
├── .env.example     the names of settings she might need
└── .env.local       her private settings (her computer only)
```

When a seat is claimed, the whole folder is renamed (`seat-2` → `dana`) and everything inside comes with it.

### "How do I give the team a file?"

Type `/share-file`. It:
1. checks the file has no passwords, account numbers or personal data in it;
2. **copies** it from your `work/` into `project/shared/`. Your original stays in your folder as your draft; the shared copy is the team's version;
3. adds a line to `shared/README.md` naming you as the owner;
4. uploads it.

Run it again to update your shared file. If someone else already owns a file with that name, it refuses and offers a
different name instead.

### "What's the point of the `CLAUDE.md` at the very top, if nobody opens the top folder?"

It **does** get read. Claude doesn't only read the `CLAUDE.md` in the folder you open; **it reads every `CLAUDE.md`
from that folder upward**, through each folder above it. So opening `project` loads both:

```
finance-workspace/
├── CLAUDE.md            ← loaded too (it's above project/)
└── project/             ← you open this
    └── CLAUDE.md        ← loaded
```

Both folders people open (`project` and `orchestrator`) sit inside `finance-workspace`, so **the top file is the one
set of rules both sessions share**: GitHub is the hub and every file must be uploaded, no secrets in uploaded files,
`.env.local` never uploads, what to do when an upload fails, never invent numbers, change only what was asked, and
the file-naming and money conventions. Without it, those rules would have to be copied into two places, and the
copies would drift apart over time.

### "So it reads the top one, but not the orchestrator's?"

Exactly. Claude loads `CLAUDE.md` files in the folder you open and in **folders above** it, never in **folders
beside** it.

```
Opening project/                          Opening orchestrator/ (CFO, planning)
finance-workspace/                        finance-workspace/
├── CLAUDE.md          ✅ (above)          ├── CLAUDE.md          ✅ (above)
├── orchestrator/                         ├── orchestrator/      ← opened
│   └── CLAUDE.md      ❌ (beside)         │   └── CLAUDE.md      ✅
└── project/           ← opened           └── project/
    └── CLAUDE.md      ✅                      └── CLAUDE.md      ❌ (beside)
```

That's what we want: your agent shouldn't start behaving like the project manager, and the project manager shouldn't
take on a teammate's job.

| File | Holds | Read by |
| --- | --- | --- |
| `finance-workspace/CLAUDE.md` | Rules for everyone (GitHub, privacy, behavior, conventions) | Every session, whichever folder is opened |
| `orchestrator/CLAUDE.md` | The planner's job: plan, write briefs, check reports | Only the CFO's planning session |
| `project/CLAUDE.md` | The receptionist: who you are, where files go, the team list, the commands | Only `project` sessions |
| `project/agents/<name>/CLAUDE.md` | One person's agent | Not loaded automatically, because it's *below* the opened folder. The receptionist finds it and reads it on purpose. |
| `C:\Users\<you>\.claude\CLAUDE.md` | Your personal preferences for all your Claude work (optional, not part of this workspace) | Every session you ever start |

**Reading is not the same as loading.** A `project` session can still *open files* in `orchestrator/` when it needs
to: reading a task brief, checking the notices, or writing its report. It just doesn't take on the orchestrator's
instructions as its own.

- **PowerShell** (`.\project\start.ps1`): access to `orchestrator/` is given up front, so Claude never asks.
- **Desktop app:** Claude asks the first time it needs a file there. Click **Allow**.

One side effect of the PowerShell way: the CFO's planning tools (`create-team` and the `qa` checker) also appear in
teammates' command lists. They're harmless there, because every agent's instructions say not to touch the
orchestrator's work. It's just clutter.

### Settings and commands work differently

`CLAUDE.md` files are read upward, but **settings and commands are read only from the folder you open**:

- `.claude/settings.json` holds the automatic upload and the permissions.
- `.claude/skills/` holds the commands.

That's why there are **three copies** of `settings.json` (top folder, `orchestrator`, `project`). It's also why the
commands live in `project/.claude/skills/`: that's the folder people open. If someone opens the wrong folder, the
commands don't show up when they type `/`. That's the clue to reopen `project`.

### What it looks like after people join

After Dana and Sam claim seats 2 and 3, each saves a skill, and each shares a file:

```
project/
├── agents/
│   ├── seat-1/                           still open (waiting for the CFO)
│   ├── dana/                             was seat-2
│   │   ├── CLAUDE.md                     Dana's agent, written from her answers
│   │   ├── work/                         her files (drafts stay here)
│   │   │   ├── 2026-12-01-month-end-ap-close-checklist.md
│   │   │   └── vendor-statement-rec-acme.csv
│   │   ├── .env.example
│   │   └── .env.local                    her settings (her computer only)
│   └── sam/                              was seat-3, same layout
├── shared/
│   ├── README.md                         | file | owner | what it is | last shared |
│   ├── 2026-12-01-month-end-ap-close-checklist.md        owner: dana
│   └── vendor-list.csv                                    owner: sam
└── .claude/
    ├── agents/
    │   ├── dana.md                       lets anyone say "use the dana agent to …"
    │   └── sam.md
    └── skills/
        ├── dana-ap-aging/                /dana-ap-aging (anyone can run it)
        └── sam-bank-rec/                 /sam-bank-rec
```

The planner's folders fill up the same way once work is handed out:

```
orchestrator/
├── prompts/month-end/round-1/ap-aging.md       the brief the planner wrote for Dana
├── reports/month-end/round-1/ap-aging.md       what Dana's Claude reported back
└── qa/month-end/round-1/ap-aging/verdict-1.md  the checker's verdict
```

### Where is it online, and can it be downloaded?

There are two different things online:

| | Address | Who uses it | Private? |
| --- | --- | --- | --- |
| **The template** (the blank starting point) | https://github.com/Gage-AI-04/finance-workspace-template | Only to make the team's copy, once | Public for now; will be made private |
| **The team's copy** (real work) | `https://github.com/<cfo-username>/finance-workspace` | Everyone, every day | **Must be private** |

Ways to get the files:

| Way | How | Use it for |
| --- | --- | --- |
| **"Use this template"** button | On the template's page: name it `finance-workspace`, choose **Private**, Create | The CFO, once, to make the team's copy (section 2b) |
| **Copy command** | `git clone https://github.com/<cfo-username>/finance-workspace.git` | Putting the team's copy on each person's computer. This keeps the automatic upload working. |
| **Download ZIP** (green **Code** button) | Unzip it anywhere | **Only for looking at the files.** A ZIP has no link back to GitHub, so nothing uploads or downloads, and `/setup` reports "not connected". |

If a copy on your computer is connected to the wrong place (for example the template), see **"Point a copy at the new
private repo"** in section 2. `/setup` also warns you if your copy is still connected to the template.

### Where things go: a cheat sheet

| I want to… | It goes in… | How |
| --- | --- | --- |
| Tell Claude something it should always know about me | `project/agents/<me>/CLAUDE.md` | Ask Claude to add it |
| Tell every agent something about the company | `project/docs/COMPANY.md` | The CFO approves; others suggest it under "To confirm" |
| Give every agent a company document (policy, chart of accounts) | `project/docs/reference/` | Ask Claude, after checking it has nothing private |
| Save a file I'm working on | `project/agents/<me>/work/` | Claude does this by default |
| Give the team a file | `project/shared/` | `/share-file` |
| Save a task I repeat | `project/.claude/skills/<me>-<task>/` | `/new-skill` |
| Correct a skill, or record a fact that changed | that skill's `context.md` | `/refine-context <skill>` |
| Store a login, ID or folder path | `project/agents/<me>/.env.local` | `/add-env` |
| Keep a sensitive file (statement, personal data) | `private/` | Ask Claude to save it there |
| Use a teammate's work | their seat or skill | "use the `<name>` agent to …" or `/<name>-<skill>` |


---

## What to expect

### `/setup` (5 minutes, first thing)
1. **Checks your computer**, showing a ✅/❌ table: Git installed, inside the workspace, connected to the team's GitHub, up to date, Git knows your name and email, seat claimed.
2. **Fixes what's missing.** For example, it asks your name and email and sets them so your changes are labelled as yours. If you're the CFO and the hub doesn't exist yet, it walks you through creating it.
3. **Explains every command**: what you type in PowerShell and what you type in Claude, and what each does.
4. **Explains how to use the workspace**: GitHub as the hub, your folders, where files go, saving skills, and how work from the CFO arrives.
5. **Tells you the next step**, usually `/claim-seat`.

Run `/setup` again any time something seems wrong.

### `/claim-seat` (about 45 minutes the first time, 30 after)
1. Asks your name and email, then takes an open seat (the CFO gets seat 1; everyone else gets the next free one).
2. **The company.** The first person to claim a seat (ideally the CFO) answers about 13 questions about the company: what it does and for whom, its size and locations, its legal entities, the fiscal year and close deadlines, the systems finance uses, the finance team, key policies and approval limits, outside partners (auditors, tax advisors), the words people use internally, and this year's priorities. That fills `project/docs/COMPANY.md`, the **company profile** every agent reads at the start of every session. Everyone after just reads a short summary and says what's wrong or missing for their part; suggested changes go to the CFO.
3. **Your role.** About 13 questions, one at a time: your title, who you report to, what you're responsible for, a normal week/month/quarter, what takes the most time, what you can decide alone and what needs sign-off, what you produce and for whom, who sends you work, your systems and files, your deadlines, how you check your work is right, the easy mistakes in your job, and what Claude must never do.
4. **Resources.** Which documents explain how things are done (chart of accounts, close checklist, policies), an example of your work done well, the reports you download, and anything the agent will need that you don't have yet. Documents you can share are copied in (company-wide ones to `docs/reference/`, yours to your `work/reference/`) after a check for private data.
5. **How you like to work:** how comfortable you are with files and AI, how you like answers, and two starter tasks.
6. Writes your agent: renames `agents/seat-<n>` to `agents/<your-name>`, fills in its `CLAUDE.md` (your `work/` folder and private settings come with the seat), and puts you in the Teams table. **Each file goes to GitHub as it's saved.**
7. **Claude Code asks permission** to save one file in the `.claude` folder (it lets teammates call your agent): choose **Yes**.
8. Reads back what your agent now knows (the company, your role, your resources) and fixes anything wrong.
9. Does your first starter task with you, if you have the files, and offers to save it as a skill.
10. Shows you the other commands. Tell the CFO when you're done.

**What to have ready:** the names of the systems you use, where your key documents live (or copies of them), one
example of your work done well, and one small task you do often (with its file, if you have it). The first person
also needs the basics about the company. Never type passwords or account numbers into Claude.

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

### `/connect-tools` (10–30 minutes, when you're ready)
Connects Claude to the systems you use, so you download and paste less.

1. **Safety check first, every time.** It checks that your copy is connected to the team's **own private** GitHub
   repository (not the public template), that `.env.local` and `private/` can't be uploaded, and that the upload
   blockers are on. **If any check fails, it stops and tells you how to fix it. Nothing gets connected until every
   check passes.**
2. **Explores.** It looks at the systems in the company profile and your agent file, asks what you'd want Claude to
   do in each, and suggests the safest way to connect, best first:
   - a **Claude app connector**: you sign in with your browser, no keys (Google Drive, Gmail, Calendar, Microsoft 365, Slack and others);
   - an **official MCP server** from the system's maker: an add-on for one system, added on your computer only;
   - an **API key**: saved with the hidden prompt into your `.env.local`;
   - **Claude in Chrome**, for websites with none of these, like a bank portal;
   - or **none**: keep downloading exports by hand, which is fine.
3. **Sets up the ones you choose.** Read-only wherever possible. You sign in and type keys yourself; Claude never
   sees them. Anything that costs money, needs an admin, or touches payroll or payments needs the CFO's OK.
4. **Checks each one** with a harmless read (list a folder, read a report). Never pays, sends or deletes as a test.
5. **Writes down what's connected** in your agent file (names only, never keys).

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
| `/connect-tools` | Claude | Connects Claude to your systems, after checking the workspace is private |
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
| `/connect-tools` says GATE FAILED | Follow the fix on each FAIL line. Most often: your copy is still connected to the template (README section 2, "Point a copy at the new private repo"), or the repo is public (GitHub → Settings → Change visibility → Private). Then run it again. |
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

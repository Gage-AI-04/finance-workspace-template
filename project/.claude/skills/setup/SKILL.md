---
name: setup
description: The first thing anyone runs after downloading the finance workspace. Checks their computer is ready, connects them to the team's GitHub hub, explains every command they will use and what it does, and ends with how to use the workspace day to day. Use when someone types /setup, has just downloaded the workspace, or asks "how do I use this?".
---

# Setup

**First, read `context.md` in this folder.** It holds the command list, the explanations and the "how to use this
workspace" guide you will walk them through.

The person may never have used Claude Code, Git or a terminal. Plain words, one step at a time. Say what each check
is for before you run it. Run the checks yourself; only ask them to do what you cannot.

## 1. Check the computer (you run these, read-only)
Explain: "I'm checking your computer has what the workspace needs." Then run, and report each as ✅ or ❌ in a table:

| Check | Command | Needs to show |
| --- | --- | --- |
| Git installed | `git --version` | a version number |
| Inside the workspace | `git rev-parse --show-toplevel` | a folder holding `orchestrator/` and `project/` |
| Connected to the team's GitHub | `git remote get-url origin` | a `github.com` address for the team's private `finance-workspace`, not the `finance-workspace-template` |
| Up to date | `git status -sb` | `## main...origin/main`, no "behind" |
| Git knows who they are | `git config user.name` and `git config user.email` | their name and email |
| Seat claimed | their name appears as `owner` in a `agents/*/CLAUDE.md` | yes or no |

## 2. Fix what is missing
Go through each ❌ in order, using the fixes in `context.md`. Notes:
- **Not connected to GitHub:** if they are the CFO setting up for the first time, walk them through "CFO: create the hub" in `context.md`. Otherwise they downloaded the wrong copy: they need `git clone <team address>` from the CFO.
- **Git identity missing:** ask their full name and work email, then set them with `git config user.name "<name>"` and `git config user.email "<email>"`. Explain: "This labels your changes, so the team can see who changed what."
- Do not write or change any file in this step.

## 3. Explain the commands
First show "Two ways to start Claude" from `context.md`, as two separate options (desktop app or PowerShell); say
both work and they can use whichever they prefer. Then show "Commands you type in PowerShell" and "Commands you type
in Claude", each row with what it does. Then say: "You only need three to start: opening the `project` folder (either
way), `/claim-seat`, and `/new-skill`."

## 4. How to use this workspace
Walk them through "How to use this workspace" in `context.md`, in five short points. Make sure they understand:
**GitHub is the team's hub. Everything saved here goes up to it automatically, and everyone else's work comes down
to them. A file that is only on their computer does not exist for the team.**

## 5. Next step
- Seat not claimed → "Next, type `/claim-seat`. It takes about 30 minutes."
- Seat claimed → "You're set. Try one of your starter tasks in `agents/<name>/CLAUDE.md`, or `/setup-chrome` if you work in websites."

If anything in a check or fix failed in a way `context.md` doesn't cover, add a line to its "Lessons" (with
`/refine-context setup`).

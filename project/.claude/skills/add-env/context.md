# Context: add-env

Read before running `/add-env`. Refine with `/refine-context add-env`.

## Purpose
Give each person a private settings file for their agent, `project/agents/<agent>/.env.local`, and a way to add to
it without opening it.

## Facts
- One file per seat: `project/agents/<agent>/.env.local`. Every seat comes with one: the start-of-session hook creates it on each computer if missing (and the script creates it if needed).
- It never goes to GitHub, and teammates never see it. Four layers: `.gitignore`; the sync script, which takes any `.env` file out of every commit; a shared pre-commit hook that refuses commits containing one; and a pre-push hook that refuses to push any commit containing one. `add-env.ps1` also refuses to write if the file is ever not ignored.
- If the person uses two computers, they add their settings on each one.
- Format, one per line: `NAME="value"`. The script handles quoting; nobody edits the file by hand. Inside the quotes, `\\` stands for one backslash and `\"` for a quote (so `C:\\Users` in the file means `C:\Users`).
- `project/agents/<agent>/.env.example` (uploaded) lists suggested names with no values.
- Script: `scripts/add-env.ps1`. `-Name` + `-Value`, `-Stdin`, or no value (hidden prompt). `-List` prints names only.

## What counts as secret
Passwords, PINs, API keys, tokens, full bank or card numbers, tax IDs, anything personal. Secrets are entered by the
person in their own PowerShell window with the hidden prompt, never typed into Claude.

Not secret: company or realm IDs, report IDs, folder paths, a work email used as a login name, URLs.

## Using a saved value later
- Read `.env.local` only when a task needs a specific value, and only that value.
- Never show a value in chat, a report, a commit message or any uploaded file. Refer to it by name ("using `QBO_COMPANY_ID`").
- Never copy a value from `.env.local` into another file.

## Suggested names
| Name | What |
| --- | --- |
| `QBO_COMPANY_ID` | QuickBooks Online company ID |
| `BANK_PORTAL_USER` | Bank portal login name |
| `BANK_PORTAL_PASSWORD` | Bank portal password (secret) |
| `EXPORTS_FOLDER` | Where downloads land, for example `C:\Users\<you>\Downloads` |
| `SHARED_DRIVE_PATH` | Path to the shared drive folder |

## Lessons
<None yet.>

## Change log
- 2026-12-01: created with the workspace template.

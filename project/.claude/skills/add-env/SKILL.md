---
name: add-env
description: Saves a setting (an ID, a folder path, a username, a password or key) to the person's own .env.local in their seat folder, so they never edit the file by hand. The file stays on their computer and is never uploaded. Use when someone types /add-env, or says "save my …", "remember my … login", "store this ID".
argument-hint: "[NAME] [value, only if not secret]"
---

# Add a setting to my .env.local

**First, read `context.md` in this folder.** It says what counts as secret and how values must and must not travel.

## 1. Whose seat
Find the person's agent: the `agents/*/CLAUDE.md` whose `owner` matches `git config user.name`. If none, say:
"Claim your seat first with `/claim-seat`; your settings live in your seat folder." and stop.

## 2. What to save
Get a name for the setting (suggest one from the list in `context.md`; uppercase with underscores) and ask:
**"Is this a password, key, PIN, account number, or anything else private?"** When unsure, treat it as secret.

## 3a. Not secret (IDs, folder paths, usernames that are not sensitive)
Run the script yourself, passing the value on standard input so special characters survive. Escape any `'` in the
value as `'\''`:

```
printf '%s' '<value>' | powershell -NoProfile -ExecutionPolicy Bypass -File "$(git rev-parse --show-toplevel)/scripts/add-env.ps1" -Seat <agent> -Name <NAME> -Stdin
```

## 3b. Secret
**Do not ask for the value and do not accept it in chat.** If they already typed it, tell them it is now in this
conversation, recommend they change it where it came from, and still save it the safe way below.

Tell them: "Open a separate PowerShell window, go to the workspace folder, and run this line. It asks for the value
and hides it as you type; I never see it."

```powershell
.\scripts\add-env.ps1 -Seat <agent> -Name <NAME>
```

Wait for them to say done.

## 4. Confirm
Run the script with `-List` (shows names, never values) and show them that `<NAME>` is there. Then add or update
one line under "Local settings" in their `agents/<agent>/CLAUDE.md`: `` - `<NAME>`: <what it is for> ``. Never the
value. That line goes to GitHub; the value does not.

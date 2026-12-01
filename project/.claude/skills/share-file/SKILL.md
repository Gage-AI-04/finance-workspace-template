---
name: share-file
description: Puts a copy of one of the person's files into the team's shared folder (project/shared/), records them as its owner, and syncs it to GitHub. Also updates a file they already shared. Use when someone types /share-file, or says "share this with the team", "put this in shared", "the team needs this file".
argument-hint: "[file to share]"
---

# Share a file with the team

**First, read `context.md` in this folder.** It has the rules for what may be shared and how ownership works.

## 1. Whose and which file
1. Find the person's agent: the `agents/*/CLAUDE.md` whose `owner` matches `git config user.name`. No seat → suggest `/claim-seat` and stop.
2. Which file? Use the argument, or ask. It should be in their own `agents/<agent>/work/`. If it is somewhere else, ask them to confirm.
3. Ask for one line: "What is this file, for the team?"

## 2. Check it is safe to share
Open the file and check against "Never share" in `context.md`. If it fails, say what you found, do not share it, and
suggest a cleaned copy (for example without account numbers) that you can make in their work folder first.

## 3. Check ownership
Look up the file name in the index table in `shared/README.md`.
- **Not there:** new shared file. Owner = this agent.
- **There, owned by this agent:** this is an update. Say so.
- **There, owned by someone else:** stop. Say who owns it; they decide. Offer to share it under a different name instead.

## 4. Share it
1. Copy (do not move) the file to `shared/<file name>`. Their own copy stays in their work folder as their working draft; the shared copy is the team's version.
2. Add or update its row in the table in `shared/README.md`: `` | `<file name>` | <agent> | <their one line> | <today, YYYY-MM-DD> | ``.
3. Tell them: "It's in `shared/` and on GitHub. The team now reads that copy. To update it later, run `/share-file` again."

The sync uploads both changes automatically; confirm with `git status -sb` before you finish.

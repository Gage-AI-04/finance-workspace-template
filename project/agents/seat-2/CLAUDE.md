---
name: "seat-2"
status: open
reserved-for: "Team member"
---

# Open seat 2

This seat is not claimed yet. To claim it, start a session in `project/` and type:

```
/claim-seat
```

Claude will ask your name and a few questions about your job, then turn this seat into your agent.

## GitHub sync (required)
This workspace is shared through GitHub across several computers. **Every file you create, edit, move or delete here
must reach GitHub before you finish your reply.** The hooks push automatically after every edit; for files made any
other way, run `bash "$(git rev-parse --show-toplevel)/scripts/sync-to-github.sh"`. Before ending a reply that
changed files, `git status -sb` must show nothing "ahead" or uncommitted. If a sync fails, stop and tell the user.
Only `private/` is never pushed. Full rules: the workspace `CLAUDE.md`.

## Skills
- `/add-env` (preloaded): saves a setting to this seat's `.env.local` without opening the file.
- `/share-file` (preloaded): gives the team a copy of a file from this seat's `work/`, in `project/shared/`.

## Local settings (.env.local)
This seat comes with a private `.env.local` in this folder, created on each computer when Claude starts: on this
computer only, never uploaded. Add to it with `/add-env`; never edit it by hand. Suggested names: `.env.example`.

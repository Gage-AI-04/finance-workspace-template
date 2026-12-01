# Context: share-file

Read before running `/share-file`. Refine with `/refine-context share-file`.

## Purpose
Keep every person's work in their own seat, and give the team one tidy place for the files everyone uses, each with
one clear owner.

## Facts
- Working files live in each seat: `project/agents/<agent>/work/`. That is where Claude saves new files.
- Shared files live in `project/shared/`. The table in `project/shared/README.md` is the index: file, owner, what it is, last shared.
- One owner per shared file. Only the owner's agent updates it, always through `/share-file`. Everyone else reads it, or uses it as an input, and asks the owner for changes.
- Sharing copies the file. The owner's copy in their work folder is their draft; the copy in `shared/` is the team's version.
- Names: keep the file's name. If a file with that name exists and someone else owns it, share under a new name, for example adding the owner: `ap-aging-summary-dana.csv`.
- Removing a shared file: only its owner, and only after asking the team (the CFO decides if unsure). Delete the file and its row together.

## Never share
- Passwords, PINs, API keys, tokens. Anything from a `.env.local`.
- Full bank or card account numbers, tax IDs, salaries, personal data about people.
- Raw exports that contain any of the above. Make a cleaned copy first.
- Anything from `private/`.

## Good things to share
Month-end checklists, reconciliation templates, vendor lists without bank details, summaries the CFO asked for,
reference tables (chart of accounts, cost centres).

## Lessons
<None yet.>

## Change log
- 2026-12-01: created with the workspace template.

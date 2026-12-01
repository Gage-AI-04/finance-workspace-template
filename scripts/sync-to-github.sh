#!/usr/bin/env bash
# Commits every change in this workspace and pushes it to GitHub, so the team always sees the latest files.
# Claude Code runs this after every file write or edit, and again at the end of every reply
# (hooks in .claude/settings.json). You can also run it by hand: bash scripts/sync-to-github.sh
#
# Exit 0 = synced or nothing to do. Exit 2 = sync failed; the message goes to Claude, which tells you.

cat > /dev/null 2>&1   # discard the hook's JSON input

cd "$(git rev-parse --show-toplevel 2>/dev/null)" || exit 0

# Not connected to GitHub yet (for example, the blank template): nothing to push.
git remote get-url origin > /dev/null 2>&1 || exit 0

git config core.hooksPath .githooks

git add -A

# Private settings files (.env.local and friends) never go to GitHub, even if .gitignore is ever changed
# or one was force-added. Take them out of the commit; they stay on this computer.
kept="$(git diff --cached --name-only --diff-filter=ACMR | bash scripts/env-guard.sh)"
if [ -n "$kept" ]; then
  echo "$kept" | while read -r f; do git rm -q --cached -- "$f"; done
fi

if git diff --cached --quiet; then
  [ -n "$kept" ] && { echo "GitHub sync: kept private settings file(s) off GitHub: $kept. Nothing else to upload." >&2; exit 2; }
  exit 0
fi

who="$(git config user.name)"
files="$(git diff --cached --name-only | head -5 | tr '\n' ' ')"
count="$(git diff --cached --name-only | wc -l | tr -d ' ')"
git commit -q -m "sync: ${who:-someone} updated ${count} file(s): ${files}" || {
  echo "GitHub sync: commit failed. Run /setup: it checks that git knows this person's name and email." >&2
  exit 2
}

branch="$(git rev-parse --abbrev-ref HEAD)"

leaked="$(git log --name-only --diff-filter=ACMR --format= HEAD --not --remotes | bash scripts/env-guard.sh | sort -u)"
if [ -n "$leaked" ]; then
  echo "GitHub sync: STOPPED. Commits on this computer contain private settings file(s): $leaked" >&2
  echo "Nothing was pushed. Tell the user and the CFO; those commits must be rewritten without the files." >&2
  exit 2
fi

if ! git pull -q --rebase origin "$branch" 2> /tmp/sync-pull.err; then
  git rebase --abort > /dev/null 2>&1
  echo "GitHub sync: someone else changed the same file. Your change is saved locally (committed) but NOT pushed." >&2
  echo "Tell the user, name the files, and ask the file's owner (see the Teams table) which version to keep." >&2
  cat /tmp/sync-pull.err >&2
  exit 2
fi

if ! git push -q origin "$branch" 2> /tmp/sync-push.err; then
  echo "GitHub sync: push failed. The change is committed locally and will go up on the next sync." >&2
  cat /tmp/sync-push.err >&2
  exit 2
fi

[ -n "$kept" ] && { echo "GitHub sync: pushed, and kept private settings file(s) off GitHub: $kept" >&2; exit 2; }
exit 0

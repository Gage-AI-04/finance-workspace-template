#!/usr/bin/env bash
# Runs when a Claude Code session starts:
# 1. gets the team's latest files from GitHub;
# 2. makes sure every seat has its private .env.local (git-ignored, never uploaded), ready for /add-env.
cat > /dev/null 2>&1
cd "$(git rev-parse --show-toplevel 2>/dev/null)" || exit 0

# Turn on the shared git hooks that block .env.local and other private settings files from ever being committed or pushed.
git config core.hooksPath .githooks

if git remote get-url origin > /dev/null 2>&1; then
  if git pull -q --rebase --autostash origin "$(git rev-parse --abbrev-ref HEAD)" > /dev/null 2>&1; then
    echo "Workspace is up to date with GitHub."
  else
    conflicts="$(git diff --name-only --diff-filter=U | tr '\n' ' ')"
    git rebase --abort > /dev/null 2>&1
    echo "GitHub sync is BLOCKED: a teammate changed the same file(s) as this computer: ${conflicts:-unknown}."
    echo "Nothing from this computer will reach GitHub until this is resolved. No rebase is in progress (it was cancelled)."
    echo "Tell the user in plain words, name the file(s), and do not edit them. To resolve, follow 'If a sync fails' in the workspace CLAUDE.md."
  fi
fi

for dir in project/agents/*/; do
  seat="$(basename "$dir")"
  env="${dir}.env.local"
  [ -f "$dir/CLAUDE.md" ] || continue
  [ -f "$env" ] && continue
  git check-ignore -q -- "$env" || continue
  printf '%s\n' "# Local settings for this seat's agent. Never uploaded to GitHub." \
    "# Add or change entries with /add-env or scripts\\add-env.ps1; no need to edit by hand." "" > "$env"
done
exit 0

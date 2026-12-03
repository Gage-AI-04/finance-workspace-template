#!/usr/bin/env bash
# Hard gate for /connect-tools. Passes only when this workspace is connected to a PRIVATE GitHub repository of the
# team's own (not the template) AND private files are protected from upload. Prints one line per check.
# Exit 0 = every check passed. Exit 1 = at least one failed: do not set up any connection.

cd "$(git rev-parse --show-toplevel 2>/dev/null)" || { echo "FAIL  Not inside the workspace folder."; exit 1; }
fail=0
pass() { echo "PASS  $1"; }
bad()  { echo "FAIL  $1"; fail=1; }

# 1. Connected to GitHub
url="$(git remote get-url origin 2>/dev/null)"
if [ -z "$url" ]; then
  bad "Not connected to GitHub (no online address). Fix: README section 2, \"Point a copy at the new private repo\"."
else
  slug="$(echo "$url" | sed -E 's#^(https://|git@)github\.com[:/]##; s#\.git$##')"
  if [ "$slug" = "$url" ] || ! echo "$slug" | grep -qE '^[^/]+/[^/]+$'; then
    bad "Connected to something that is not GitHub: $url"
    slug=""
  else
    pass "Connected to GitHub: $slug"
  fi
fi

# 2. Not the template
if [ -n "$slug" ]; then
  case "$slug" in
    */finance-workspace-template) bad "Connected to the TEMPLATE ($slug), not the team's own copy. Fix: README section 2b." ;;
    *) pass "Not the template" ;;
  esac
fi

# 3. Private: GitHub shows a public repository to anyone; a private one only to people signed in with access.
if [ -n "$slug" ]; then
  code="$(curl -s -o /dev/null -w '%{http_code}' --max-time 15 "https://api.github.com/repos/$slug")"
  if [ "$code" = "200" ]; then
    bad "The repository is PUBLIC: anyone on the internet can read it. Fix: on GitHub, repository Settings > Danger Zone > Change visibility > Private."
  elif [ "$code" = "404" ]; then
    if git ls-remote --exit-code origin HEAD > /dev/null 2>&1; then
      pass "Repository is private, and this computer is signed in to it"
    else
      bad "Can't reach the repository: it doesn't exist, or this computer isn't signed in to GitHub with access. Fix: run /setup."
    fi
  else
    bad "Couldn't check whether the repository is private (no internet, or GitHub didn't answer: $code). Try again later."
  fi
fi

# 4. Private files are ignored by .gitignore
probe() { git check-ignore -q --no-index -- "$1"; }
missing=""
for p in .env .env.local private/check.txt project/agents/any-seat/.env.local; do
  probe "$p" || missing="$missing $p"
done
for d in project/agents/*/; do
  probe "${d}.env.local" || missing="$missing ${d}.env.local"
done
if [ -z "$missing" ]; then pass ".gitignore keeps .env, .env.local and private/ off GitHub"
else bad ".gitignore does NOT protect:$missing. Fix: restore .gitignore from the template, then run /setup."; fi

# 5. The upload blockers are switched on
if [ "$(git config core.hooksPath)" = ".githooks" ] && [ -f .githooks/pre-commit ] && [ -f .githooks/pre-push ]; then
  pass "Upload blockers for private files are on"
else
  bad "Upload blockers are off. Fix: close Claude and open the project folder again (session start turns them on)."
fi

# 6. No private file has ever been uploaded from here
tracked="$(git ls-files | bash scripts/env-guard.sh)"
if [ -z "$tracked" ]; then pass "No private settings file is in the repository"
else bad "These private files are in the repository: $tracked. Stop and tell the CFO; they must be removed from GitHub."; fi

echo
if [ "$fail" -eq 0 ]; then echo "GATE PASSED: safe to set up connections."; else echo "GATE FAILED: do not set up any connection until every line says PASS."; fi
exit "$fail"

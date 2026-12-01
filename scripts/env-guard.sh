#!/usr/bin/env bash
# Shared by the sync script and the git hooks. Prints private settings files found in the input file list.
# Private: .env, .env.local, .env.<anything>, <name>.env.local, in any folder. Allowed: .env.example.
grep -E '(^|/)(\.env(\.[^/]*)?|[^/]+\.env\.local)$' | grep -vE '(^|/)\.env\.example$'
exit 0

# Context: setup-chrome

Read before running `/setup-chrome`. Facts checked against https://code.claude.com/docs/en/chrome on 2026-12-01.
Refine with `/refine-context setup-chrome` when the docs change.

## Purpose
Let Claude work in websites the person already uses, in their own signed-in Chrome, so tasks like "pull last month's
statement from the bank portal" can be done with them watching.

## Requirements
- Google Chrome, Microsoft Edge or another Chromium browser.
- A direct Claude plan: Pro, Max, Ultra, Team or Enterprise, signed in to Claude Code with `/login`. It does not work when Claude Code runs on an API key.
- Extension version 1.0.36 or later.

## Links and commands
- Extension: https://chromewebstore.google.com/detail/claude/fcoeoabgfenejglbffodgkkbkcdhcgfn
- In Claude Code: `/chrome` shows status, connects, manages site permissions, and has "Enabled by default".
- One session only: start with `claude --chrome`. Skip it for one session: `claude --no-chrome`.
- Having it on uses more of Claude's working memory per session; leave it off by default if they rarely use websites.

## Safety rules
- Claude never types passwords, card numbers or bank account numbers. The person signs in themselves.
- Claude never pays, approves, submits or sends anything in a website without the person saying yes to that exact action.
- Downloads from a website (statements, exports) go to `private/` if they contain account numbers or personal data.

## Lessons
<None yet.>

## Change log
- 2026-12-01: created with the workspace template.

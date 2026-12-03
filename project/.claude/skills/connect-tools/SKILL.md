---
name: connect-tools
description: Explores which of the person's systems Claude could connect to (Claude app connectors, MCP servers, API keys), recommends the safest way for each, and walks them through setting up the ones they choose, with keys kept in their private .env.local or on their computer only. Hard gate first: the workspace must be on a private GitHub repository with private files protected. Use when someone types /connect-tools, or asks to connect Claude to Google Drive, Outlook, QuickBooks, a bank or any other system.
disable-model-invocation: true
---

# Connect tools

**First, read `context.md` in this folder.** It explains the three kinds of connection, which to prefer, the
safety rules, and what to recommend for common finance systems.

The person may be new to this. Plain words, one step at a time. You never see, type or store a password or key:
the person enters those themselves, in a sign-in page or a hidden prompt.

## 1. HARD GATE: nothing else happens until this passes
Explain: "Before connecting anything, I'm checking your workspace is private and your private files can't be
uploaded." Then run:

```
bash "$(git rev-parse --show-toplevel)/scripts/check-private-hub.sh"
```

Show the result as a table of PASS/FAIL lines.
- **Any FAIL: stop here.** Tell them which line failed and the fix it names, in plain words. Do not explore,
  recommend or set up any connection, and do not offer a way around the check. Offer `/setup` to help with the fix,
  then run this command again.
- **All PASS:** say "Your workspace is private and protected. Let's see what we can connect." and carry on.

Run the gate again at the start of every `/connect-tools`, even if it passed before.

## 2. Whose seat
Find the person's agent: the `agents/*/CLAUDE.md` whose `owner` matches `git config user.name`. No seat: suggest
`/claim-seat` first, and stop.

## 3. Explore
1. Read the "Systems" table in `docs/COMPANY.md` and "Systems and files" in their agent file.
2. Ask: "Which of these would be most useful for Claude to reach directly, and what would you want it to do there?" Suggest the candidates in `context.md` that fit their systems.
3. For each system they pick, find the route, in this order of preference (details in `context.md`):
   1. **A Claude app connector:** sign in with a browser, no keys. Ask them to check the Claude app's connector list (Settings → Connectors → Browse) for it.
   2. **An official MCP server** from the system's maker, or one listed in the Claude connector directory.
   3. **An API key** used by a script, stored in their `.env.local` with `/add-env`.
   4. **Claude in Chrome** (`/setup-chrome`) for a website with none of the above, such as a bank portal.
   5. **None:** keep downloading exports by hand. Say so plainly; that's fine.
4. Show a table: system, route, what it would let Claude do, access level (read-only or read-write), and your recommendation. Recommend **read-only** wherever the system offers it.
5. Ask which to set up now. Anything that costs money, needs an admin, or touches payments needs the CFO's OK (if they are not the CFO, they ask her first).

## 4. Set up each one they chose
Follow the matching steps in `context.md` ("Setting up a connector", "Setting up an MCP server", "Setting up an API
key"). Key rules:
- They sign in and approve in their own browser. They type keys only into a hidden prompt (`.\scripts\add-env.ps1`) or into the command they run in their own PowerShell window, never into this chat.
- If they paste a key or password into the chat anyway: tell them it is now in this conversation, recommend they replace it at the system, and do not write it anywhere.
- MCP servers are added for **this computer only** (`--scope local`). Never write a key into `.mcp.json`, a `CLAUDE.md`, or any file outside `.env.local`.
- Never install an MCP server or package from a source you can't confirm is the system's maker or the Claude connector directory. If unsure, don't.

## 5. Check each one works
Do one harmless read with it (list a folder, read today's calendar, fetch one record). Never send, pay, approve,
delete or change anything as a test.

## 6. Write it down (names only, never keys)
1. In their `agents/<name>/CLAUDE.md`, under "Connections", add one row per connection: name, route, what it is for, access level, date.
2. For each API key saved, add its name (no value) to `agents/<name>/.env.example`.
3. If they are the CFO, mark the system `have (connected via <route>)` in `../orchestrator/access.md`.
4. Confirm with `git status -sb` that these notes reached GitHub, and run `bash scripts/env-guard.sh` on `git ls-files` to confirm no key file was uploaded.

Finish with what is connected, what each is for, and the safety rules from `context.md` in three lines.

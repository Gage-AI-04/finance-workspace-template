# Context: connect-tools

Read before running `/connect-tools`. Refine with `/refine-context connect-tools` when something changes (a new
connector appears, a vendor changes how its keys work, a step fails).

## Purpose
Let each person's agent reach the systems they use, so they download and paste less, without any password, key or
financial data ever reaching GitHub or the chat.

## Why the hard gate
A connection gives Claude access to real company systems. Its keys live in `.env.local` (and, for MCP servers, in
the computer's own Claude settings). The gate (`scripts/check-private-hub.sh`) makes sure, every time, that:
1. the workspace is connected to the team's **own** GitHub repository, not the public template;
2. that repository is **private**;
3. `.gitignore` keeps `.env`, every `.env.local` and `private/` from being uploaded;
4. the upload blockers (`.githooks/`) are switched on;
5. no private settings file is already in the repository.
If any of these fails, a key could end up somewhere public. So nothing is connected until all five pass.

## The kinds of connection, best first

| Route | What it is | Where secrets live | Best for |
| --- | --- | --- | --- |
| **Claude app connector** | Turned on in the Claude app: Settings → Connectors. You sign in to the system in a browser and approve access. | Nowhere on disk: the sign-in is held by your Claude account. | Google Drive, Gmail, Calendar, Microsoft 365, Slack and others in the app's connector list |
| **MCP server** | A small add-on that lets Claude talk to one system. Added with one command in PowerShell. Needs Claude Code installed (README section 1, Option B). | This computer's Claude settings (`--scope local`): never in the workspace, never uploaded. | Systems with an official MCP server from their maker or the Claude connector directory |
| **API key** | A key the system issues so a script can read its data. | Your seat's `.env.local`, through `/add-env` (hidden prompt). Never uploaded. | Systems with an API but no connector or MCP server |
| **Claude in Chrome** | Claude works in the website in your own Chrome, while you watch. | Your browser's own sign-in. | Websites with none of the above: bank portals, vendor portals |
| **None** | Keep downloading exports by hand. | – | Anything else. Perfectly fine. |

## Candidates for a finance team
Check each in the Claude app's connector list (Settings → Connectors → Browse) or on the system maker's own website.
Availability changes; never assume one exists. Prefer read-only access.

| System | Likely route | What Claude could do |
| --- | --- | --- |
| Google Drive / Sheets | Connector | Read shared spreadsheets and documents |
| Gmail / Google Calendar | Connector | Find invoices or statements in email; check close-week meetings |
| Microsoft 365 (Outlook, OneDrive, SharePoint, Excel) | Connector, if listed | The same, for Microsoft shops |
| Slack / Teams | Connector, if listed | Read a finance channel for requests |
| Accounting system (QuickBooks Online, Xero, NetSuite and others) | Official MCP server or API, if the vendor offers one; often needs an admin to approve an "app" | Read reports (P&L, balance sheet, AP/AR aging) instead of exporting them |
| Payroll (Gusto, ADP and others) | API or none; often admin-only | Usually best left as manual exports: payroll is sensitive |
| Expense / cards (Ramp, Brex and others) | API or MCP, if offered | Read transactions for reconciliation |
| Bank portal | Claude in Chrome, or none | Download statements with you watching. Never payments. |
| Job or billing system (ServiceTitan and others) | API, if offered; often admin-only | Read job and invoice reports |

## Setting up a connector
1. In the Claude app: click your name (bottom left) → **Settings** → **Connectors** → **Browse** (or **Add**).
2. Find the system → **Connect**.
3. Sign in to the system in the browser window that opens, and approve. Where it offers a choice, pick **read-only** or the fewest permissions.
4. Back in Claude, start a new session in `project` so the connector loads, then check it with one harmless read.

## Setting up an MCP server
1. Confirm the source: the system maker's own documentation, or the Claude connector directory. Not a blog, not a random GitHub page.
2. Write out the exact command for them, with `<YOUR_KEY>` where a key goes, for example:
   `claude mcp add --scope local <name> --transport http <official-url> --header "Authorization: Bearer <YOUR_KEY>"`
   (the exact form comes from the maker's documentation).
3. They open their **own PowerShell window**, paste it, replace `<YOUR_KEY>` themselves, and press Enter. You never see the key. `--scope local` keeps it on this computer only.
4. They check it with `claude mcp list` (it shows names, not keys). Then start a new session in `project` and do one harmless read.

## Setting up an API key
1. They create the key in the system's own settings (often under "Developers", "API" or "Integrations"). Read-only if offered. An admin may need to approve.
2. Save it with the hidden prompt, in their own PowerShell window:
   `.\scripts\add-env.ps1 -Seat <name> -Name <SYSTEM>_API_KEY`
3. Confirm with `-List` that the name is saved (names only).

## Safety rules
- Read-only first. Never use a connection to pay, approve, submit, send or delete anything.
- You never see, type or store a password or key. Keys live only in `.env.local` or this computer's Claude settings.
- Only official sources for MCP servers. If unsure, don't install.
- Anything that costs money, needs an admin, or touches payroll or payments: the CFO decides first.
- If a key is ever pasted in chat or shows up in a file, tell the person to replace it at the system straight away.

## Lessons
<None yet.>

## Change log
- 2026-12-03: created with the workspace template.

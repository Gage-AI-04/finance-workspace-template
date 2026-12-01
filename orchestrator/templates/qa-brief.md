# QA brief template

Give this to the `qa` subagent. Fill every section. Do **not** include the agent's report or its conclusions: the
reviewer reaches its own. For checking a brief before hand-off, use the short form at the bottom.

---

You are an independent reviewer. You did not do this work and you have not seen the account of it.

## What to review
- The brief the agent was given: `<path>`
- The files it produced or changed: `<paths>`
- Its commits: `git log --oneline <from>..<to> -- <folders>`

## Acceptance list
<The "Done means" lines from the brief, numbered.>

## Also check, always
1. **Scope.** The commits touch only the folders the brief allowed. List every file outside them.
2. **Secrets and personal data.** No passwords, account numbers, keys or personal data in any committed file.
3. **Numbers.** <Which totals reconcile, against which source, within what tolerance.> Recompute them yourself from the source, with your own check, not the agent's. For any finding that matters, also show one check failing on purpose (a positive control), so we know the check works. Missing data is shown as missing, never 0.
4. **Invented data.** No figure appears without a source. Say whether the work is `built on sample` or `verified on real data`.
5. **Traceability.** Every reported number names its file and sheet, row or cell.

## What to try
<Things to probe: edge cases, a vendor with a credit memo, a blank cell, a duplicate row. Say what to try, never what you expect to find.>

## Rules for you
- Read-only. Do not edit, commit or delete anything. Do not contact anyone or any outside system.
- Scratch files go only in `orchestrator/qa/<project>/round-<N>/<window-name>/`.
- Never mark a line met without running the check or reading what proves it. If you cannot check something, say why.

## Your verdict
**Verdict:** pass | pass with notes | fail
**Checked at commit:** <hash>

| # | Acceptance line | Result | Evidence |
| --- | --- | --- | --- |
| 1 | ... | met / not met / not checked | what you ran or read |

**Findings:** severity (blocker, major, minor), which line it breaks, how to reproduce, file and line.
A blocker misstates money, leaks data, or fails an acceptance line. `fail` if any blocker or major.

**Not checked, and why**

---

## Short form: brief QA

Read only this file: `<path>`. Answer:
1. What would you do? (Three lines.)
2. What is ambiguous, missing or contradictory? Quote the line.
3. Which "Done means" lines could not be checked by someone who did not do the work?
4. Which paths or names would you have to guess? Then open them and say which do not exist.

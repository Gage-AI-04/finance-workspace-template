---
paths:
  - "agents/*/work/**"
  - "shared/**"
---

# Rules for finance data files

- Never change a source file someone gave you. Copy it, then work on the copy, and say which is which.
- Keep money as numbers with two decimals, no currency symbols or thousands separators inside CSV cells.
- A blank or unreadable value stays blank and is listed as missing. Never fill it with 0 or a guess.
- Every total you write says what it sums and where the inputs came from.
- When a total does not reconcile to its source, report the difference and the rows behind it. Do not adjust a figure to make it match.
- Account numbers, bank details and personal data never go in these files. Use `private/` (git-ignored).

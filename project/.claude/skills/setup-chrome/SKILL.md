---
name: setup-chrome
description: Walks a person through installing and connecting Claude in Chrome, so Claude can read and work in websites (bank portals, accounting software, vendor sites) through their own Chrome browser. Use when someone types /setup-chrome or asks Claude to use a website.
disable-model-invocation: true
---

# Set up Claude in Chrome

**First, read `context.md` in this folder.** It has the current install link, requirements and safety rules.

Go one step at a time and wait for them to say "done" before the next.

1. **Check the requirements** in `context.md` with them (browser, plan, how they signed in). If one is not met, stop and say what is missing.
2. **Install the extension:** give them the Chrome Web Store link from `context.md`. They click "Add to Chrome", then pin it (puzzle-piece icon → pin "Claude").
3. **Sign in** to the extension with the same Claude account they use for Claude Code.
4. **Connect it to Claude Code:** they type `/chrome` in this session and choose to connect. To have it on in every session, choose "Enabled by default". For a single session instead, they can start with `claude --chrome`.
5. **Test it:** ask Claude to open a harmless page (for example the company website) and read its title. If it works, they are set.
6. **Tell them the safety rules** from `context.md` in three lines.

If any step fails, write what happened under "Lessons" in `context.md` (use `/refine-context setup-chrome`).

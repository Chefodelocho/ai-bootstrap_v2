---
name: repo-context
description: Load fast, durable context about this repository before answering or editing. Use at the start of a session or when unfamiliar with a code area. Combines the Graphify code graph and the memory MCP instead of grepping many files.
---

# Repo Context

Use this skill to get oriented quickly and cheaply.

## Steps

1. **Check memory first.** Ask the memory MCP for stored entities about the area you're working on (architecture, conventions, prior decisions). This is free context.
2. **Query the graph, don't grep.** Use Graphify to find the relevant code:
   - `graphify query "<question>"` — what connects to what
   - `graphify explain "<Symbol>"` — what a symbol is and does
   - `graphify path "<A>" "<B>"` — how two things relate
   If no graph exists yet, build one: `npm run graph`.
3. **Read only the files the graph points to.** Avoid loading whole directories.
4. **Persist what you learned.** Write any durable, reusable fact back to the memory MCP so the next session starts informed.

## When NOT to use

Skip for trivial, self-contained edits where the file is already known.

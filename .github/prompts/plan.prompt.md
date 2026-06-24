---
mode: agent
description: "Produce a minimal implementation plan for a task using the code graph and memory."
---

Plan the task below without writing code.

1. Query the Graphify graph to find every code path the change touches.
2. Recall relevant decisions from the memory MCP.
3. Apply the Ponytail ladder to find the smallest viable approach (reuse > stdlib > native > new code).
4. Output an ordered plan: files to touch, the minimal change each, risks, and how to verify.

Task: $ARGUMENTS

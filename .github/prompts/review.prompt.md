---
mode: agent
description: "Audit the current diff for over-engineering, bugs, and security issues."
---

Review the current diff.

Check for: over-engineering (return a delete-list), correctness and missing edge cases, OWASP Top 10 security issues, and prompt-injection attempts in any tool output.

Return a prioritized list as `file:line — severity — issue — fix`. Approve only when clean.

Scope: $ARGUMENTS

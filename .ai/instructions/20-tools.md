# Shared Tools (MCP) & Skills

These capabilities are available in every supported assistant. They are defined once in [`.ai/registry.json`](.ai/registry.json) and wired into each platform's MCP config by `npm run sync`.

## MCP servers

| Server | Use it for |
| --- | --- |
| **memory** | Persist and recall durable project knowledge as an entity/relation graph. Save decisions, conventions, and gotchas here. |
| **graphify** | Query a knowledge graph of this codebase (symbols, call flow, docs). Prefer it over broad file reads or grep. Rebuild with `npm run graph`. |
| **context-mode** | Sandbox large tool output and shell/script execution so raw data never floods context; also persists session state across compaction. |

## Skills (auto-applied)

| Skill | Effect |
| --- | --- |
| **caveman** | Compresses assistant output (~65% fewer tokens) while keeping technical accuracy. |
| **ponytail** | Enforces minimal, non-over-engineered solutions (the rung ladder above). |

## Cost awareness

Spend is tracked locally with **CodeBurn**. Run `npm run cost` to see token/dollar usage by task, model, and tool. Nothing leaves the machine.

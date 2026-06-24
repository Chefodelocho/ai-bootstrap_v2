#!/usr/bin/env bash
# bootstrap.sh — one-time setup for the unified AI dev template.
#
# Installs the shared external tools and generates every platform config.
# Safe to re-run. Skips anything already present; never fails the whole run
# because one optional tool is missing.
set -uo pipefail

say()  { printf '\033[1;36m▸ %s\033[0m\n' "$*"; }
ok()   { printf '\033[1;32m  ✓ %s\033[0m\n' "$*"; }
warn() { printf '\033[1;33m  ! %s\033[0m\n' "$*"; }
have() { command -v "$1" >/dev/null 2>&1; }

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

say "1/5  Graphify (code knowledge graph + MCP)"
# Source uv env if installed but not yet on PATH
[ -f "$HOME/.local/bin/env" ] && source "$HOME/.local/bin/env" 2>/dev/null || true
if have uv; then
  uv tool install "graphifyy[mcp]" >/dev/null 2>&1 && ok "graphify installed (uv)" || warn "graphify install failed"
elif have pipx; then
  pipx install "graphifyy[mcp]" >/dev/null 2>&1 && ok "graphify installed (pipx)" || warn "graphify install failed"
elif have python3; then
  python3 -m pip install --user "graphifyy[mcp]" >/dev/null 2>&1 \
    || python3 -m pip install --user --break-system-packages "graphifyy[mcp]" >/dev/null 2>&1 \
    && ok "graphify installed (python3 pip)" || warn "graphify install failed (try: pip install graphifyy[mcp])"
else
  warn "no uv/pipx/python3 found — install uv (https://astral.sh/uv) or Python 3"
fi

say "2/5  Ponytail (anti-over-engineering skill)"
if have npm; then
  npm install --prefix /tmp/ponytail-install @dietrichgebert/ponytail >/dev/null 2>&1
  PT_SRC="/tmp/ponytail-install/node_modules/@dietrichgebert/ponytail"
  if [ -d "$PT_SRC/skills" ]; then
    for skill_dir in "$PT_SRC/skills"/*/; do
      skill_name="$(basename "$skill_dir")"
      for dest in ".agents/skills" ".claude/skills" ".github/skills"; do
        mkdir -p "$ROOT/$dest/$skill_name"
        cp "$skill_dir/SKILL.md" "$ROOT/$dest/$skill_name/SKILL.md" 2>/dev/null || true
      done
    done
    ok "ponytail skills installed"
  else
    warn "ponytail install skipped/failed (optional)"
  fi
else
  warn "npm not found — install Node 18+ to add ponytail"
fi

say "3/5  npm dependencies (context-mode, codeburn, memory MCP run via npx on demand)"
if have npm; then
  npm install >/dev/null 2>&1 && ok "node deps ready" || warn "npm install had issues"
else
  warn "npm not found — install Node 18+"
fi

say "4/5  Generate platform configs from .ai/"
node scripts/sync.mjs

echo
ok "Bootstrap complete."
echo "  • Build the code graph:   npm run graph"
echo "  • Check AI spend:         npm run cost"
echo "  • Re-sync after edits:    npm run sync"
echo "  • Open in RooCode, GitHub Copilot, or Claude Code — all share the same config."

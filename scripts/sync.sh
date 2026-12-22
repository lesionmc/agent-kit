#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SOURCE_RULE="$REPO_ROOT/rules/AGENTS.md"
PLUGIN_JSON="$REPO_ROOT/plugin.json"

if [[ ! -f "$SOURCE_RULE" ]]; then
  echo "[ERR] Source rule not found: $SOURCE_RULE" >&2
  exit 1
fi

# 1. Validate plugin.json if python3 or node is available
if command -v python3 >/dev/null 2>&1; then
  python3 -m json.tool "$PLUGIN_JSON" >/dev/null
  echo "[OK] plugin.json is valid JSON"
fi

# 2. Check file size (< 24,000 bytes)
RULE_SIZE=$(wc -c < "$SOURCE_RULE" | tr -d ' ')
if (( RULE_SIZE >= 24000 )); then
  echo "[ERR] rules/AGENTS.md is ${RULE_SIZE} bytes (exceeds 24,000 byte limit)" >&2
  exit 1
fi
echo "[OK] rules/AGENTS.md size: ${RULE_SIZE} bytes (< 24,000 limit)"

# 3. Sync to Claude Code & Codex
for target in "$HOME/.claude/CLAUDE.md" "$HOME/.codex/AGENTS.md"; do
  mkdir -p "$(dirname "$target")"
  cp "$SOURCE_RULE" "$target"
  cmp -s "$SOURCE_RULE" "$target"
  echo "[OK] Synced -> $target"
done

echo "[DONE] All 3 tools (Antigravity / Claude Code / Codex) are in sync!"

---
name: sync-agent-kit
description: Sync personal global AI rules and skills in agent-kit across Antigravity, Claude Code, Codex, and GitHub, with integrity and remote verification. Use when updating agent-kit rules/skills, syncing across tools, or pulling latest changes on another computer.
---

# Sync `agent-kit` Workflow

Use this skill whenever the user asks to update, validate, sync, or pull their personal `agent-kit` repository (`~/.gemini/config/plugins/agent-kit`).

## Repository & Targets

- **Source of truth**: `~/.gemini/config/plugins/agent-kit/`
  - Global rules: `rules/AGENTS.md` (plain Markdown, must stay under 24,000 bytes)
  - Custom skills: `skills/<skill-name>/SKILL.md`
  - Antigravity manifest: `plugin.json`
- **Synced local targets**:
  - Antigravity: loads `agent-kit` natively as a global plugin
  - Claude Code: `~/.claude/CLAUDE.md`
  - Codex: `~/.codex/AGENTS.md`
- **Remote repository**: `https://github.com/lesionmc/agent-kit.git` (`main` branch)

## Standard Procedure

1. **Apply edits inside `agent-kit`** (never edit `~/.claude/CLAUDE.md` or `~/.codex/AGENTS.md` directly; always edit `rules/AGENTS.md`).
2. **Run the cross-tool sync & validation script**:
   - Windows: `pwsh -NoProfile -File "$HOME\.gemini\config\plugins\agent-kit\scripts\sync.ps1"`
   - macOS / Linux: `bash ~/.gemini/config/plugins/agent-kit/scripts/sync.sh`
3. **Commit and push to GitHub** (if local changes were made):
   - Stage changes, commit with a concise message, and `git push origin main`.
   - If pulling updates on another computer: run `git pull --ff-only origin main` first, then run the sync script in Step 2.
4. **Verify before reporting**:
   - Confirm sync script exited `0` and all 3 tools match.
   - Confirm local `HEAD` matches `git ls-remote origin refs/heads/main`.
   - Confirm `git status --short` is clean.

#!/usr/bin/env pwsh
<#
.SYNOPSIS
Sync agent-kit/rules/AGENTS.md to Claude Code (~/.claude/CLAUDE.md) and Codex (~/.codex/AGENTS.md),
and verify plugin integrity.
#>
$ErrorActionPreference = "Stop"

$RepoRoot = Split-Path -Parent $PSScriptRoot
$SourceRule = Join-Path $RepoRoot "rules\AGENTS.md"
$PluginJson = Join-Path $RepoRoot "plugin.json"

if (-not (Test-Path $SourceRule)) {
    throw "Source rule not found: $SourceRule"
}

# 1. Validate plugin.json
$null = Get-Content $PluginJson -Raw | ConvertFrom-Json
Write-Host "[OK] plugin.json is valid JSON"

# 2. Validate AGENTS.md size (< 24,000 bytes Antigravity per-file cap)
$ruleSize = (Get-Item $SourceRule).Length
if ($ruleSize -ge 24000) {
    throw "rules/AGENTS.md is $ruleSize bytes (exceeds 24,000 byte limit)!"
}
Write-Host "[OK] rules/AGENTS.md size: $ruleSize bytes (< 24,000 limit)"

# 3. Sync to Claude Code & Codex
$targets = @(
    @{ Name = "Claude Code"; Path = Join-Path $HOME ".claude\CLAUDE.md" },
    @{ Name = "Codex";       Path = Join-Path $HOME ".codex\AGENTS.md" }
)

$sourceHash = (Get-FileHash -Path $SourceRule -Algorithm SHA256).Hash

foreach ($t in $targets) {
    $parentDir = Split-Path -Parent $t.Path
    if (-not (Test-Path $parentDir)) {
        New-Item -ItemType Directory -Path $parentDir -Force | Out-Null
    }
    Copy-Item -LiteralPath $SourceRule -Destination $t.Path -Force
    $targetHash = (Get-FileHash -Path $t.Path -Algorithm SHA256).Hash
    if ($targetHash -ne $sourceHash) {
        throw "Hash mismatch after syncing to $($t.Name): $($t.Path)"
    }
    Write-Host "[OK] Synced -> $($t.Name): $($t.Path)"
}

# 4. Hygiene checks (non-fatal warnings)
$dupRulesDir = Join-Path $HOME ".gemini\config\rules"
if (Test-Path $dupRulesDir) {
    $dupCount = (Get-ChildItem -File $dupRulesDir -Filter "*.md" -ErrorAction SilentlyContinue).Count
    if ($dupCount -gt 0) {
        Write-Warning "Found $dupCount standalone rule file(s) in $dupRulesDir (check for duplicates)."
    }
}

$sharedSkillsDir = Join-Path $HOME ".agents\skills"
if (Test-Path $sharedSkillsDir) {
    $sharedCount = (Get-ChildItem -Directory $sharedSkillsDir -ErrorAction SilentlyContinue).Count
    if ($sharedCount -gt 0) {
        Write-Warning "Found $sharedCount skill(s) in cross-tool shared dir $sharedSkillsDir."
    }
}

Write-Host "[DONE] All 3 tools (Antigravity / Claude Code / Codex) are in sync! SHA256: $($sourceHash.Substring(0, 12))..."

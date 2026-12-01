# Starts your agent session: Claude Code in this folder, able to read briefs and write reports in the orchestrator folder.
Set-Location $PSScriptRoot
claude --add-dir (Join-Path (Split-Path $PSScriptRoot -Parent) "orchestrator")

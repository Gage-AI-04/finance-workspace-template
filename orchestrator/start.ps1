# Starts the orchestrator: Claude Code in this folder, able to read the project folder beside it.
Set-Location $PSScriptRoot
claude --add-dir (Join-Path (Split-Path $PSScriptRoot -Parent) "project")

# Adds or updates one setting in a seat's .env.local, without anyone opening the file.
# The file is git-ignored: it stays on this computer and is never uploaded to GitHub.
#
#   .\scripts\add-env.ps1 -Seat dana -Name BANK_PORTAL_USER        asks for the value, hidden as you type
#   .\scripts\add-env.ps1 -Seat dana -Name QBO_COMPANY_ID -Value 1234
#   .\scripts\add-env.ps1 -Seat dana -List                         shows the names saved, never the values
#
# Claude passes non-secret values on standard input with -Stdin. It never prints a value.
param(
  [Parameter(Mandatory = $true)][string]$Seat,
  [string]$Name,
  [string]$Value,
  [switch]$Stdin,
  [switch]$List
)
$ErrorActionPreference = 'Stop'

$root = Split-Path $PSScriptRoot -Parent
$seatDir = Join-Path $root "project\agents\$Seat"
if (-not (Test-Path $seatDir)) { Write-Error "No seat folder project\agents\$Seat. Check the name, or claim a seat with /claim-seat." }
$file = Join-Path $seatDir '.env.local'

Push-Location $root
git check-ignore -q -- "project/agents/$Seat/.env.local"
$ignored = ($LASTEXITCODE -eq 0)
Pop-Location
if (-not $ignored) { Write-Error "Stopped: project\agents\$Seat\.env.local is not git-ignored, so it could be uploaded. Tell the CFO." }

$lines = @()
if (Test-Path $file) { $lines = @(Get-Content -LiteralPath $file -Encoding UTF8) }

if ($List) {
  $names = $lines | Where-Object { $_ -match '^[A-Z][A-Z0-9_]*=' } | ForEach-Object { ($_ -split '=', 2)[0] }
  if (-not $names) { Write-Output "No settings saved yet in project\agents\$Seat\.env.local." }
  else { Write-Output "Settings saved in project\agents\$Seat\.env.local (names only):"; $names | ForEach-Object { Write-Output "  $_" } }
  exit 0
}

if (-not $Name) { Write-Error "Give a -Name, for example -Name BANK_PORTAL_USER." }
$Name = $Name.Trim().ToUpper() -replace '[\s-]+', '_'
if ($Name -notmatch '^[A-Z][A-Z0-9_]*$') { Write-Error "Name must be letters, numbers and underscores, starting with a letter: $Name" }

if ($Stdin) { $Value = [Console]::In.ReadToEnd().TrimEnd("`r", "`n") }
elseif (-not $PSBoundParameters.ContainsKey('Value')) {
  $secure = Read-Host -AsSecureString "Value for $Name (hidden as you type)"
  $ptr = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($secure)
  try { $Value = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($ptr) } finally { [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($ptr) }
}
if ($Value -match "[`r`n]") { Write-Error "The value must be on one line." }

$escaped = $Value.Replace('\', '\\').Replace('"', '\"')
$entry = "$Name=`"$escaped`""

if ($lines.Count -eq 0) {
  $lines = @("# Local settings for this seat's agent. Never uploaded to GitHub.", "# Add or change entries with /add-env or scripts\add-env.ps1; no need to edit by hand.", "")
}
$found = $false
$lines = @($lines | ForEach-Object { if ($_ -match "^$Name=") { $found = $true; $entry } else { $_ } })
if (-not $found) { $lines += $entry }

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
[IO.File]::WriteAllLines($file, [string[]]$lines, $utf8NoBom)

$verb = if ($found) { 'Updated' } else { 'Saved' }
Write-Output "$verb $Name in project\agents\$Seat\.env.local. It stays on this computer and is not uploaded to GitHub."

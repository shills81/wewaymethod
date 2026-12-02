# Re-check every WEWay Method proof in Lean 4 (Windows PowerShell).
# Needs: git and elan (https://github.com/leanprover/elan). Uses a few GB of disk for the Mathlib cache.
# Usage: .\verify.ps1            (optional: $env:FC_REF = "<branch, tag or commit>")
$ErrorActionPreference = "Stop"
$Here = $PSScriptRoot
$Work = if ($env:WORK) { $env:WORK } else { Join-Path $Here ".verify" }
$Ref = if ($env:FC_REF) { $env:FC_REF } else { "main" }
$Modules = "WEWayGrid","WEWayMethod","WEWayMaster","WEWay3Ds","WEWayLetters","WEWayLettersD4","WEWayCircle","WEWayMixed","WEWayRepeated","WEWayCircleGeneral","WEWayAltruism","WEWaySVO","WEWayHumanAI","WEWayCirclePotential","WEWayNetwork"
$Fc = Join-Path $Work "formal-conjectures"
if (-not (Test-Path (Join-Path $Fc ".git"))) {
  New-Item -ItemType Directory -Force -Path $Work | Out-Null
  git clone https://github.com/google-deepmind/formal-conjectures.git $Fc
  if ($LASTEXITCODE) { exit 1 }
}
Set-Location $Fc
git fetch --quiet origin $Ref; if ($LASTEXITCODE) { exit 1 }
git checkout --quiet FETCH_HEAD; if ($LASTEXITCODE) { exit 1 }
Copy-Item (Join-Path $Here "lean\*.lean") "FormalConjectures\Other\" -Force
lake exe cache get; if ($LASTEXITCODE) { exit 1 }
lake build ($Modules | ForEach-Object { "FormalConjectures.Other.$_" }); if ($LASTEXITCODE) { exit 1 }
$hits = Select-String -Path (Join-Path $Here "lean\*.lean") -Pattern "sorry" | Where-Object { $_.Line -notmatch "no sorry" }
if ($hits) { $hits; Write-Error "Found 'sorry' above: not fully proved." }
Write-Host "All WEWay Method files built with no errors and no sorry."

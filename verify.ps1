# Re-check every WEWay Method proof in Lean 4 (Windows PowerShell): the 15 core files in lean/,
# the 7 files in crypto/lean/, and the witnesses in checks/.
# Needs: git and elan (https://github.com/leanprover/elan). Uses a few GB of disk for the Mathlib cache.
# Usage: .\verify.ps1            (optional: $env:FC_REF = "<branch, tag or commit>")
$ErrorActionPreference = "Stop"
$Here = $PSScriptRoot
$Work = if ($env:WORK) { $env:WORK } else { Join-Path $Here ".verify" }
# formal-conjectures as of December 1, 2026: Lean 4.33.1 and Mathlib v4.33.1, the versions the proofs were written for.
$Ref = if ($env:FC_REF) { $env:FC_REF } else { "9870f42b191eef34b172f7f9da2e9c5ac23e771a" }
$Modules = "WEWayGrid","WEWayMethod","WEWayMaster","WEWay3Ds","WEWayLetters","WEWayLettersD4","WEWayCircle","WEWayMixed","WEWayRepeated","WEWayCircleGeneral","WEWayAltruism","WEWaySVO","WEWayHumanAI","WEWayCirclePotential","WEWayNetwork"
$Crypto = "WEWayKeyShare","WEWayKeyShare2","WEWayKeyShare3","WEWayKeyShare4","WEWayCheckBound","WEWayMigration","WEWaySigning"
$Fc = Join-Path $Work "formal-conjectures"
if (-not (Test-Path (Join-Path $Fc ".git"))) {
  New-Item -ItemType Directory -Force -Path $Work | Out-Null
  git clone --filter=blob:none --no-checkout https://github.com/google-deepmind/formal-conjectures.git $Fc
  if ($LASTEXITCODE) { exit 1 }
}
Set-Location $Fc
git fetch --quiet origin $Ref; if ($LASTEXITCODE) { exit 1 }
git checkout --quiet --force FETCH_HEAD; if ($LASTEXITCODE) { exit 1 }
Copy-Item (Join-Path $Here "lean\*.lean") "FormalConjectures\Other\" -Force
New-Item -ItemType Directory -Force -Path "WEWayCrypto" | Out-Null
Copy-Item (Join-Path $Here "crypto\lean\*.lean") "WEWayCrypto\" -Force
Copy-Item (Join-Path $Here "checks\WEWayWitness.lean") "WEWayCrypto\" -Force
# Tell Lake about the crypto files and the witnesses (this edits the downloaded copy only).
$Roots = (($Crypto + "WEWayWitness") | ForEach-Object { '"' + $_ + '"' }) -join ", "
$Lib = "`n[[lean_lib]]`nname = `"WEWayCrypto`"`nsrcDir = `"WEWayCrypto`"`nroots = [$Roots]`n[lean_lib.leanOptions]`nweak.linter.style.copyright.formalConjectures = false`nweak.linter.style.moduleDocstring = false`n"
[System.IO.File]::AppendAllText((Join-Path (Get-Location).Path "lakefile.toml"), $Lib)
lake exe cache get; if ($LASTEXITCODE) { exit 1 }
$Targets = @($Modules | ForEach-Object { "FormalConjectures.Other.$_" }) + $Crypto + "WEWayWitness"
lake build $Targets; if ($LASTEXITCODE) { exit 1 }
$Files = (Join-Path $Here "lean\*.lean"), (Join-Path $Here "crypto\lean\*.lean"), (Join-Path $Here "checks\*.lean")
$hits = Select-String -Path $Files -Pattern "sorry" | Where-Object { $_.Line -notmatch 'no `?sorry' }
if ($hits) { $hits; Write-Error "Found 'sorry' above: not fully proved." }
Write-Host "All 22 WEWay Method files and the witnesses built with no errors and no sorry."

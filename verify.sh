#!/usr/bin/env bash
# Re-check every WEWay Method proof in Lean 4: the 15 core files in lean/, the 7 files in crypto/lean/,
# and the witnesses in checks/.
# Needs: git and elan (https://github.com/leanprover/elan). Uses a few GB of disk for the Mathlib cache.
# Usage: ./verify.sh            (optional: FC_REF=<branch, tag or commit> ./verify.sh)
# For the audit of axioms and the lock on every statement, run checks/run.sh afterwards (Linux).
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
WORK="${WORK:-$HERE/.verify}"
# formal-conjectures as of December 1, 2026: Lean 4.33.1 and Mathlib v4.33.1, the versions the proofs were written for.
FC_REF="${FC_REF:-9870f42b191eef34b172f7f9da2e9c5ac23e771a}"
MODULES="WEWayGrid WEWayMethod WEWayMaster WEWay3Ds WEWayLetters WEWayLettersD4 WEWayCircle WEWayMixed WEWayRepeated WEWayCircleGeneral WEWayAltruism WEWaySVO WEWayHumanAI WEWayCirclePotential WEWayNetwork"
CRYPTO="WEWayKeyShare WEWayKeyShare2 WEWayKeyShare3 WEWayKeyShare4 WEWayCheckBound WEWayMigration WEWaySigning"

FC="$WORK/formal-conjectures"
if [ ! -d "$FC/.git" ]; then
  mkdir -p "$WORK"
  git clone --filter=blob:none --no-checkout https://github.com/google-deepmind/formal-conjectures.git "$FC"
fi
cd "$FC"
git fetch --quiet origin "$FC_REF" && git checkout --quiet --force FETCH_HEAD
cp "$HERE"/lean/*.lean FormalConjectures/Other/
mkdir -p WEWayCrypto
cp "$HERE"/crypto/lean/*.lean "$HERE"/checks/WEWayWitness.lean WEWayCrypto/
# Tell Lake about the crypto files and the witnesses (this edits the downloaded copy only).
{
  printf '\n[[lean_lib]]\nname = "WEWayCrypto"\nsrcDir = "WEWayCrypto"\nroots = ['
  for m in $CRYPTO WEWayWitness; do printf '"%s", ' "$m"; done
  printf ']\n[lean_lib.leanOptions]\nweak.linter.style.copyright.formalConjectures = false\nweak.linter.style.moduleDocstring = false\n'
} >> lakefile.toml
lake exe cache get
TARGETS=""; for m in $MODULES; do TARGETS="$TARGETS FormalConjectures.Other.$m"; done
lake build $TARGETS $CRYPTO WEWayWitness
if grep -n "sorry" "$HERE"/lean/*.lean "$HERE"/crypto/lean/*.lean "$HERE"/checks/*.lean | grep -v "no \`\?sorry" ; then
  echo "Found 'sorry' in a file above: not fully proved." >&2; exit 1
fi
echo "All 22 WEWay Method files and the witnesses built with no errors and no sorry."

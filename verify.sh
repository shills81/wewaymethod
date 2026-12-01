#!/usr/bin/env bash
# Re-check every WEWay Method proof in Lean 4.
# Needs: git and elan (https://github.com/leanprover/elan). Uses a few GB of disk for the Mathlib cache.
# Usage: ./verify.sh            (optional: FC_REF=<branch, tag or commit> ./verify.sh)
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
WORK="${WORK:-$HERE/.verify}"
FC_REF="${FC_REF:-main}"
MODULES="WEWayGrid WEWayMethod WEWayMaster WEWay3Ds WEWayLetters WEWayLettersD4 WEWayCircle WEWayMixed WEWayRepeated WEWayCircleGeneral WEWayAltruism WEWaySVO WEWayHumanAI WEWayCirclePotential WEWayNetwork"

if [ ! -d "$WORK/formal-conjectures/.git" ]; then
  mkdir -p "$WORK"
  git clone https://github.com/google-deepmind/formal-conjectures.git "$WORK/formal-conjectures"
fi
cd "$WORK/formal-conjectures"
git fetch --quiet origin "$FC_REF" && git checkout --quiet FETCH_HEAD
cp "$HERE"/lean/*.lean FormalConjectures/Other/
lake exe cache get
TARGETS=""; for m in $MODULES; do TARGETS="$TARGETS FormalConjectures.Other.$m"; done
lake build $TARGETS
if grep -n "sorry" "$HERE"/lean/*.lean | grep -v "no sorry" ; then
  echo "Found 'sorry' in a file above: not fully proved." >&2; exit 1
fi
echo "All WEWay Method files built with no errors and no sorry."

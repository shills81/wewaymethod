#!/usr/bin/env bash
# Audit every WEWay Method theorem and compare every statement with the lock. Run ./verify.sh first: this reads
# the files that it compiled. Needs Linux, git and Python 3.11 or later.
# Usage: checks/run.sh            audit, built, lock and replay
#        checks/run.sh --write    writes checks/claims.lock again, after a statement was changed on purpose
#
# The checks are the programs in tools/lean of anthropics/crypto-notes (MIT or CC0), fetched at a fixed commit.
# Its authors have not reviewed this work, and using their programs does not mean that they endorse it.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
WORK="${WORK:-$HERE/../.verify}"
TOOLS_REF="a9d52cd52f439085d5bcb306a8c318cd258878e9"

if [ ! -d "$WORK/formal-conjectures/.lake" ]; then
  echo "Run ./verify.sh first." >&2; exit 1
fi
if [ ! -d "$WORK/crypto-notes/.git" ]; then
  git init --quiet "$WORK/crypto-notes"
  git -C "$WORK/crypto-notes" remote add origin https://github.com/anthropics/crypto-notes.git
fi
git -C "$WORK/crypto-notes" fetch --quiet --depth 1 --filter=blob:none origin "$TOOLS_REF"
git -C "$WORK/crypto-notes" sparse-checkout set tools
git -C "$WORK/crypto-notes" checkout --quiet --force "$TOOLS_REF"

# The Lean version and the compiled files are those of formal-conjectures.
cd "$WORK/formal-conjectures"
LEAN_BIN="$(lake env lean --print-prefix)/bin"
LEAN_PATH="$(lake env printenv LEAN_PATH | tr ':' '\n' | while read -r d; do realpath -m "$d"; done | paste -sd: -)"
export LEAN_PATH PATH="$LEAN_BIN:$PATH"

cd "$HERE"
CHECK="$WORK/crypto-notes/tools/lean/check.py"
if [ "${1:-}" = "--write" ]; then
  python3 "$CHECK" --write lock
else
  python3 "$CHECK" audit built lock replay
fi

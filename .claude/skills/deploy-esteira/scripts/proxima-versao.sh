#!/usr/bin/env bash
# Sugere a próxima versão (SemVer) pelos commits desde a última tag vX.Y.Z (Conventional Commits).
#   BREAKING CHANGE / tipo! → sobe o primeiro número · feat → o do meio · resto (fix, refactor...) → o último
set -euo pipefail
ULT=$(git describe --tags --abbrev=0 --match 'v[0-9]*' 2>/dev/null || echo "v0.0.0")
IFS=. read -r MA MI PA <<< "${ULT#v}"
LOG=$(git log --format='%s%n%b' "${ULT}..HEAD" 2>/dev/null || git log --format='%s%n%b')
[ -n "$LOG" ] || { echo "Nada novo desde $ULT" >&2; exit 1; }
if grep -qE '^[a-z]+(\(.+\))?!:|BREAKING CHANGE' <<< "$LOG"; then MA=$((MA+1)); MI=0; PA=0
elif grep -qE '^feat(\(.+\))?:' <<< "$LOG"; then MI=$((MI+1)); PA=0
else PA=$((PA+1)); fi
echo "v$MA.$MI.$PA"
echo "(última: $ULT · $(git rev-list --count "${ULT}..HEAD" 2>/dev/null || echo '?') commits)" >&2

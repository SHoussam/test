#!/usr/bin/env bash
set -euo pipefail

BRANCH_A="${1:-feat/123m57f9wxg-header-redesign}"
BRANCH_B="${2:-feat/123m57f9wxh-dashboard-greeting}"

echo "=== Checking File Overlap ==="
echo "Branch A: $BRANCH_A"
echo "Branch B: $BRANCH_B"
echo ""

BASE=$(git merge-base "$BRANCH_A" "$BRANCH_B" 2>/dev/null || echo "main")
echo "Common ancestor: $(git rev-parse --short "$BASE")"
echo ""

FILES_A=$(git diff --name-only "$BASE" "$BRANCH_A" | sort)
FILES_B=$(git diff --name-only "$BASE" "$BRANCH_B" | sort)

echo "Changed in $BRANCH_A:"
echo "${FILES_A:-  (none committed)}"
echo ""
echo "Changed in $BRANCH_B (committed):"
echo "${FILES_B:-  (none committed yet — check working tree with git status)}"
echo ""

UNCOMMITTED=$(git status --porcelain | awk '{print $2}' | sort || true)
if [[ -n "$UNCOMMITTED" ]]; then
  echo "Uncommitted files in current working tree:"
  echo "$UNCOMMITTED"
  echo ""
fi

echo "Overlapping files (likely conflict after commit):"
comm -12 <(echo "$FILES_A") <( (echo "$FILES_B"; echo "$UNCOMMITTED") | sort -u | grep -v '^$' ) || echo "  (none)"

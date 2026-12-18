#!/usr/bin/env bash
set -euo pipefail

echo "=== Git Workflow Lab: Branch Status ==="
echo "Current branch: $(git branch --show-current)"
echo ""

echo "--- Local Branches (vs main) ---"
for branch in $(git for-each-ref --format='%(refname:short)' refs/heads/); do
  counts=$(git rev-list --left-right --count "main...${branch}")
  behind=$(echo "$counts" | awk '{print $1}')
  ahead=$(echo "$counts" | awk '{print $2}')
  printf "  %-42s ahead: %s | behind: %s\n" "$branch" "$ahead" "$behind"
done

echo ""
echo "--- Working Tree Status ---"
git status -s || true

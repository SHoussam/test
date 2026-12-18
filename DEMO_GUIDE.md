# Live Demo Guide — ClickUp + Git + GitHub

This repo is pre-staged so **you commit the changes yourself** and trigger a clean, realistic merge conflict during your demo.

## Current State

1. `main` — Base project committed and pushed to GitHub.
2. `feat/123m57f9wxg-header-redesign` (**updated / ahead**) — Already has **1 commit ahead of `main`** pushed to GitHub. Updates `APP_CONFIG` in `src/app.js` and `:root` accent tokens in `src/styles.css` (Indigo theme).
3. `feat/123m57f9wxh-dashboard-greeting` (**behind / currently checked out**) — Branched from base `main` with **uncommitted edits waiting for you** in `src/app.js` and `src/styles.css` (Emerald theme).

## Step-by-Step Demo Flow

### 1. Inspect the workspace & uncommitted changes
```bash
./tools/branch-status.sh
./tools/check-overlap.sh
git diff
```

### 2. Commit your own changes on the behind branch
```bash
git add src/app.js src/styles.css
git commit -m "feat(123m57f9wxh): update dashboard greeting and emerald badge"
git push -u origin feat/123m57f9wxh-dashboard-greeting
```

### 3. Simulate merging the updated branch first (`main` moves forward)
```bash
git checkout main
git merge feat/123m57f9wxg-header-redesign
git push origin main
```

### 4. Now try merging the behind branch (triggers the merge conflict!)
```bash
git checkout feat/123m57f9wxh-dashboard-greeting
git merge main
```
You will see a clean conflict in:
- `src/app.js` (`APP_CONFIG` block)
- `src/styles.css` (`:root` accent colors)

### 5. Resolve the conflict, preview, and finish
1. Pick or combine the lines you want in `src/app.js` and `src/styles.css`.
2. Preview the app with `./tools/preview.sh`.
3. Stage, commit, and push the merge commit:
```bash
git add src/app.js src/styles.css
git commit -m "chore(123m57f9wxh): resolve merge conflict with main"
git push origin feat/123m57f9wxh-dashboard-greeting
```
4. Open a PR on GitHub (`SHoussam/test`) and update the ClickUp ticket status!

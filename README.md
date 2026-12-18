# Workflow Lab (`SHoussam/test`)

A lightweight sandbox project for simulating a professional **ClickUp + Git + GitHub** team workflow — including ticket-based branching, pushing updates, and resolving merge conflicts.

## ClickUp Tickets (Space: `test`)

| Ticket ID | Title | Status | Branch Role |
|---|---|---|---|
| [`123m57f9wxf`](https://app.clickup.com/t/123m57f9wxf) | [SETUP] Initialize base project structure & dev tools | complete | `main` |
| [`123m57f9wxg`](https://app.clickup.com/t/123m57f9wxg) | [UI] Redesign header title, subtitle & accent theme | in progress | `feat/123m57f9wxg-header-redesign` (**updated / ahead**) |
| [`123m57f9wxh`](https://app.clickup.com/t/123m57f9wxh) | [FEAT] Update dashboard greeting & status badge | in progress | `feat/123m57f9wxh-dashboard-greeting` (**behind / uncommitted changes waiting for you**) |
| [`123m57f9wxj`](https://app.clickup.com/t/123m57f9wxj) | [BUG] Fix empty task validation on form submit | to do | Practice ticket |
| [`123m57f9wxk`](https://app.clickup.com/t/123m57f9wxk) | [DOCS] Document Git branching & PR conflict workflow | to do | Docs / demo walkthrough |

## Quick Dev Tools

```bash
./tools/branch-status.sh   # Show current branch, ahead/behind counts vs main, dirty files
./tools/check-overlap.sh   # Detect files overlapping between the two feature branches
./tools/preview.sh         # Open app locally on http://localhost:4173
```

See [DEMO_GUIDE.md](./DEMO_GUIDE.md) for the step-by-step live demo walkthrough.

# MediSlot – Medicine Reminder Technical Contribution

Suggested branch: `feature/medicine-reminders-backend`

This contribution package contains the technical design and delivery plan for extending MediSlot's browser-local medicine reminders into an authenticated, PostgreSQL-backed feature.

## Contents
- `docs/architecture.md` – system design, data flow, security and scheduling.
- `docs/api-contract.md` – proposed REST API.
- `database/001_medicine_reminders.sql` – proposed PostgreSQL migration.
- `tests/TEST-PLAN.md` – test strategy, cases and acceptance criteria.
- `deployment/DEPLOYMENT.md` – staging/production deployment plan and environment configuration.
- `.github/workflows/backend-ci.yml` – GitHub Actions workflow for existing backend checks.
- `src/medicine-reminders/implementation-notes.md` – integration checklist.

## Current status
This is a **technical contribution scaffold**. The SQL and docs are prepared, but the new API routes, storage adapters, scheduler and notification provider must be implemented and tested in the actual MediSlot repository before the feature can be called complete. The CI workflow runs the existing backend scripts; add the new reminder-specific tests as implementation proceeds.

## Add it to your friend's repository
Copy the contents into the repository, preserving folders. Then:
```bash
git switch -c feature/medicine-reminders-backend
git add docs/medicine-reminders-contribution database/medicine-reminders deployment/medicine-reminders tests/medicine-reminders .github/workflows/backend-ci.yml
git commit -m "feat: add medicine reminder backend delivery plan"
git push -u origin feature/medicine-reminders-backend
```
Adjust the `git add` paths to the actual destination paths you choose. Open a pull request for review.

Never commit `.env`, credentials, tokens, patient records or production data.

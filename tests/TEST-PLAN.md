# Testing Strategy and Test Cases

## Test levels
1. **Unit tests:** validators, recurrence calculation and dose-state transitions.
2. **Service tests:** ownership rules and storage behavior.
3. **API integration tests:** HTTP status codes, authentication and complete request flows.
4. **Database tests:** constraints, indexes and migration behavior against a disposable PostgreSQL database.
5. **Manual UI acceptance:** reminder creation, cross-device retrieval and notification permissions.

## Required cases
- Empty medicine name/dose rejected.
- Invalid local time/time zone rejected.
- Repeat days outside 1–7 or duplicate weekdays rejected.
- End date earlier than start date rejected.
- Occurrences generated only on selected days and within active date range.
- Unauthenticated request returns `401`.
- Non-patient role returns `403`.
- Patient can create/list/update/delete own reminder.
- Patient cannot read or change another patient's reminder.
- Duplicate dose event returns `409`.
- Database rejects invalid status and duplicate reminder occurrence.
- Disabled reminders do not produce future scheduled jobs.
- Scheduler retry does not dispatch duplicate occurrence notifications.

## Example commands
Run from `backend/` after integrating the implementation:
```bash
npm test
npm run test:api
npm run db:verify
```
Also run the frontend build from `frontend/`:
```bash
npm run build
```
Use a disposable local/test database for migration tests. Never run destructive tests against production.

## Acceptance criteria
- Reminder data persists after backend restart.
- Same patient can retrieve reminders from another device after signing in.
- Different patients cannot access one another's reminders.
- Dose status persists after refresh.
- API validation and error responses match the documented contract.
- Test output is attached to the pull request. Clearly list any tests not run.

# Integration Notes

Follow MediSlot's existing Express route, service, store and migration patterns; do not create a parallel backend structure.

## Suggested implementation files
- `backend/db/migrations/002_medicine_reminders.sql` – adapt proposed SQL to actual schema and numbering.
- `backend/src/routes/medicine-reminders.js` – authenticated patient routes.
- `backend/src/services/medicine-reminders.js` – validation, ownership and business rules.
- `backend/src/store/medicine-reminders.js` – storage facade.
- `backend/src/store/pg/medicine-reminders.js` – PostgreSQL implementation.
- `backend/src/store/memory/medicine-reminders.js` – memory implementation if demo/test mode requires it.
- `backend/tests/medicine-reminders.test.js` – service/API tests.

## Integration checklist
1. Inspect actual user table, ID type, migration runner and store interfaces.
2. Reuse existing authentication middleware and role conventions.
3. Register routes in the existing Express app.
4. Implement PostgreSQL and memory stores consistently if both modes are supported.
5. Add request validation using the existing validation library.
6. Test ownership isolation and duplicate dose events.
7. Run backend unit/API tests, frontend build and migration verification.
8. Update main API/database docs only after implementation is integrated and tested.

# MediSlot Deployment Plan

This is a deployment runbook template for the existing React/Vite frontend, Express backend and PostgreSQL database. Confirm actual package scripts, API port, health route and hosting provider settings in the repository before deploying.

## 1. Environments
Maintain separate development, staging and production environments. Use a separate database and credentials for each. Do not copy real patient data into development or staging.

## 2. Required configuration
Configure secrets in the hosting provider's environment-variable dashboard, not in Git.

### Backend
- `NODE_ENV=production`
- `PORT` – use the port supplied by the hosting platform if required.
- `DATABASE_URL` – managed PostgreSQL connection string.
- `JWT_SECRET` – strong random secret of at least the length required by the application.
- `FRONTEND_ORIGIN` / CORS origin – exact deployed frontend origin, matching the variable names used by the current backend.
- Any existing cookie, hospital time-zone or seed settings required by the project.
- Notification provider credentials only after a real provider integration exists.

Do not assume the variable names above are all currently implemented; check `backend/src/config.js` and the `.env.example` files.

### Frontend
- Set the Vite API/proxy configuration to the deployed backend URL using the variable name supported by the current frontend.
- Configure the production site URL and HTTPS.
- Do not put private server secrets in `VITE_*` variables; Vite exposes these values to browser code.

## 3. Database release
1. Provision managed PostgreSQL with backups enabled.
2. Restrict database network access to the backend service where supported.
3. Verify the migration's foreign-key target and ID type against the actual MediSlot schema.
4. Take a backup/snapshot before applying migrations.
5. Run the repository's migration command once as a release step, not on every web request.
6. Verify schema and indexes; run database verification tests against staging.
7. Keep a documented rollback/restore plan.

The included SQL is a proposal and assumes a UUID `users(id)` table. It must be adapted if the actual schema differs.

## 4. Build and deploy
### Backend
- Install dependencies with the lockfile (`npm ci` where a lockfile exists).
- Run automated tests.
- Deploy the backend service using the repository's actual start script.
- Configure HTTPS, secure cookies, CORS and trusted proxy settings for the hosting platform.
- Add a health-check endpoint only if the application provides one; otherwise implement and test one before configuring provider health checks.

### Frontend
- Install dependencies with the lockfile.
- Run `npm run build`.
- Deploy the generated Vite `dist/` directory to a static hosting service.
- Configure SPA fallback so application routes serve `index.html`.
- Verify the frontend calls the deployed API, not localhost.

## 5. Reminder worker and notifications
Do not rely on a browser timer for background reminders. Deploy the scheduler as a separate worker or managed scheduled process. Make jobs idempotent and persist dispatch outcomes. Configure a supported delivery channel (for example, Web Push) only after subscription management, permission UX, service worker and provider integration have been implemented and tested.

## 6. Post-deployment smoke tests
- Register/sign in with a non-production test account.
- Confirm patient/doctor/admin access boundaries.
- Create, edit, disable and delete a test reminder.
- Verify reminder persistence after service restart and from a second browser.
- Record a dose and verify it remains after refresh.
- Confirm one patient cannot access another patient's reminder.
- Check application logs for startup, database and notification-worker errors without logging sensitive reminder content.
- Verify HTTPS, cookie behavior, CORS and frontend SPA routing.

## 7. Release safety
- Deploy to staging first.
- Require reviewed pull requests and passing CI.
- Back up the database before schema changes.
- Do not use demo credentials or sample accounts in production.
- Do not claim reminder delivery is reliable until end-to-end notification tests pass.
- If a release fails, disable the new reminder UI/route using a feature flag if available, then follow the database restore/rollback plan.

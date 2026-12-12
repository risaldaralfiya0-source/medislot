# Medicine Reminder Backend – Architecture

## Objective
Persist reminder schedules and dose history on the server so a patient can retrieve them from another signed-in device. The current MediSlot feature notes describe browser `localStorage` storage without cross-device synchronization.

## Request and data flow
1. Patient signs in through MediSlot's existing authentication.
2. React calls `/api/medicine-reminders` using the authenticated session.
3. Express middleware identifies the patient.
4. The service validates input and checks ownership.
5. PostgreSQL stores reminder definitions and dose events.
6. A server-side worker finds due occurrences and requests notification delivery.
7. The frontend refreshes reminder and dose status from the API.

## Components
- React UI: create/edit/disable reminders; show due doses; mark taken or skipped.
- Express routes: HTTP interface.
- Auth middleware: reuse existing cookie/JWT and patient-role checks.
- Service layer: validation, ownership, recurrence and state transitions.
- PostgreSQL: persistent reminder and dose records.
- Scheduler/worker: separate process or managed job runner; idempotent.
- Notification adapter: provider abstraction; credentials remain in environment secrets.

## Scheduling
Store local time and an IANA time zone such as `Asia/Kolkata`. Generate due occurrences from recurrence settings. Use a unique key per reminder occurrence so retries do not create duplicate notifications. A browser-only timer is unreliable when the page is closed. Production delivery needs server-side scheduling and a supported channel such as Web Push with a service worker or native push. Do not promise delivery until the provider confirms it.

## Security and privacy
- Derive `patient_id` from the authenticated session; never trust a client-supplied owner ID.
- Require the patient role.
- Scope every read/update/delete to the authenticated patient.
- Validate medicine name, dose text, time, time zone and repeat days.
- Rate-limit mutations.
- Avoid logging medicine names, dose details or other sensitive reminder content.
- Use HTTPS and secure cookie settings in production.

This feature tracks user-entered reminders; it does not prescribe medicines or recommend doses.

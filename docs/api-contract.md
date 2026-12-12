# Proposed REST API Contract

Base path: `/api/medicine-reminders`. All endpoints require an authenticated patient session. Patient identity comes from authentication middleware.

| Method | Endpoint | Purpose |
|---|---|---|
| GET | `/` | List current patient's reminders |
| POST | `/` | Create reminder |
| PATCH | `/:id` | Update an owned reminder |
| DELETE | `/:id` | Delete an owned reminder |
| POST | `/:id/doses` | Record a taken/skipped dose event |

## Create reminder body
```json
{
  "medicine_name": "Example medicine",
  "dose_text": "As prescribed",
  "local_time": "08:30",
  "timezone": "Asia/Kolkata",
  "repeat_days": [1, 2, 3, 4, 5, 6, 7],
  "starts_on": "2026-12-12",
  "ends_on": null
}
```
Use ISO weekday values 1 (Monday) through 7 (Sunday).

## Record dose body
```json
{
  "scheduled_for": "2026-12-12T08:30:00+05:30",
  "status": "taken"
}
```
Allowed statuses: `taken`, `skipped`. Pending is derived when no event exists for a due occurrence. Enforce one event per reminder occurrence.

## Error conventions
`400` invalid input; `401` unauthenticated; `403` role not permitted; `404` resource not found for current patient; `409` duplicate dose event; `429` rate limit exceeded.

These are proposed contracts. Align naming and response envelopes with the existing MediSlot API before implementation.

-- Proposed PostgreSQL schema. Review actual user table name and ID type first.
-- Assumes public.users(id) exists and is UUID; adapt to the real schema.

CREATE TABLE IF NOT EXISTS medicine_reminders (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    patient_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    medicine_name VARCHAR(120) NOT NULL,
    dose_text VARCHAR(120) NOT NULL,
    local_time TIME NOT NULL,
    timezone VARCHAR(64) NOT NULL DEFAULT 'Asia/Kolkata',
    repeat_days SMALLINT[] NOT NULL,
    starts_on DATE NOT NULL,
    ends_on DATE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT medicine_reminders_valid_repeat_days
      CHECK (cardinality(repeat_days) BETWEEN 1 AND 7
        AND repeat_days <@ ARRAY[1,2,3,4,5,6,7]::SMALLINT[]),
    CONSTRAINT medicine_reminders_valid_date_range
      CHECK (ends_on IS NULL OR ends_on >= starts_on)
);

CREATE INDEX IF NOT EXISTS idx_medicine_reminders_patient_active
  ON medicine_reminders(patient_id, is_active);

CREATE TABLE IF NOT EXISTS medicine_dose_events (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    reminder_id UUID NOT NULL REFERENCES medicine_reminders(id) ON DELETE CASCADE,
    scheduled_for TIMESTAMPTZ NOT NULL,
    status VARCHAR(12) NOT NULL CHECK (status IN ('taken', 'skipped')),
    recorded_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT medicine_dose_events_one_per_occurrence
      UNIQUE (reminder_id, scheduled_for)
);

CREATE INDEX IF NOT EXISTS idx_medicine_dose_events_reminder_schedule
  ON medicine_dose_events(reminder_id, scheduled_for DESC);

-- Add user_id to telemetry rows for ownership isolation
-- Safe to run multiple times.

ALTER TABLE device_telemetry ADD COLUMN IF NOT EXISTS user_id BIGINT;

-- Query pattern: WHERE device_sn = ? AND user_id = ? ORDER BY time DESC
CREATE INDEX IF NOT EXISTS idx_device_telemetry_user_device_time ON device_telemetry (user_id, device_sn, time DESC);


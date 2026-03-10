-- Device command publish logs (MQTT)
CREATE TABLE IF NOT EXISTS device_command_logs (
  id BIGSERIAL PRIMARY KEY,
  user_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  device_sn TEXT NOT NULL,
  command_key TEXT NOT NULL,
  topic TEXT NOT NULL,
  payload JSONB NOT NULL DEFAULT '{}'::jsonb,
  qos INT NOT NULL DEFAULT 1,
  retain BOOLEAN NOT NULL DEFAULT FALSE,
  status TEXT NOT NULL DEFAULT 'ok', -- ok | error
  error TEXT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_device_command_logs_user_time
  ON device_command_logs (user_id, created_at DESC);

CREATE INDEX IF NOT EXISTS idx_device_command_logs_user_device_time
  ON device_command_logs (user_id, device_sn, created_at DESC);


-- 設備遙測事件時序表：MQTT devices/{sn}/telemetry/event 寫入後由後端訂閱並存入此表
-- 用於「狀態變更/事件」：例如 ry1_status 變更，避免污染一般 telemetry（temp/humi...）
CREATE TABLE IF NOT EXISTS device_telemetry_events (
    time       TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    device_sn  VARCHAR(64) NOT NULL,
    user_id    BIGINT,
    target     VARCHAR(64),
    payload    JSONB NOT NULL DEFAULT '{}'
);

CREATE INDEX IF NOT EXISTS idx_device_telemetry_events_device_time ON device_telemetry_events (device_sn, time DESC);
CREATE INDEX IF NOT EXISTS idx_device_telemetry_events_user_device_time ON device_telemetry_events (user_id, device_sn, time DESC);
CREATE INDEX IF NOT EXISTS idx_device_telemetry_events_target_time ON device_telemetry_events (device_sn, target, time DESC);

COMMENT ON TABLE device_telemetry_events IS '設備遙測事件：MQTT devices/{sn}/telemetry/event 訂閱寫入，供事件查詢與狀態變更';


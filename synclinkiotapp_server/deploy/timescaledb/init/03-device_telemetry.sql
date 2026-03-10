-- 設備遙測時序表：MQTT devices/{sn}/telemetry 寫入後由後端訂閱並存入此表
-- 使用一般表以相容各版 TimescaleDB（create_hypertable 簽名因版本而異）；INSERT/SELECT 行為相同。
CREATE TABLE IF NOT EXISTS device_telemetry (
    time       TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    device_sn  VARCHAR(64) NOT NULL,
    payload    JSONB NOT NULL DEFAULT '{}'
);

CREATE INDEX IF NOT EXISTS idx_device_telemetry_device_time ON device_telemetry (device_sn, time DESC);

COMMENT ON TABLE device_telemetry IS '設備遙測：MQTT devices/{sn}/telemetry 訂閱寫入，供時序查詢與圖表';

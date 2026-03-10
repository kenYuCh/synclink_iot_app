-- 測量 key → 顯示名稱、單位（後端 mapping；ESP32 只送數據，Flutter 用此顯示名稱與單位）
CREATE TABLE IF NOT EXISTS measurement_mappings (
    key   VARCHAR(64) PRIMARY KEY,
    label VARCHAR(128) NOT NULL,
    unit  VARCHAR(32)  NOT NULL DEFAULT ''
);

COMMENT ON TABLE measurement_mappings IS '測量 key 對應顯示名稱與單位；供 Flutter 顯示，ESP32 僅發布數值';

-- 種子：常用測量 key
INSERT INTO measurement_mappings (key, label, unit) VALUES
    ('temp', '溫度', '°C'),
    ('humi', '濕度', '%'),
    ('co2', '二氧化碳', 'ppm')
ON CONFLICT (key) DO NOTHING;

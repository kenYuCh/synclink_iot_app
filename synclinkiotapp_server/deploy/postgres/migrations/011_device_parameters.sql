-- 設備測量參數：為 measurement_mappings 增加 type，供 device_parameters API 回傳（Designed.md device_parameter_database）
ALTER TABLE measurement_mappings
  ADD COLUMN IF NOT EXISTS type VARCHAR(32) NOT NULL DEFAULT 'float';

COMMENT ON COLUMN measurement_mappings.type IS '數值型別：float, int, bool；供 device_parameters payload 與 Flutter 顯示';

-- 更新既有種子（若存在）
UPDATE measurement_mappings SET type = 'float' WHERE key IN ('temp', 'humi') AND (type IS NULL OR type = '');
UPDATE measurement_mappings SET type = 'int'  WHERE key = 'co2' AND (type IS NULL OR type = '');

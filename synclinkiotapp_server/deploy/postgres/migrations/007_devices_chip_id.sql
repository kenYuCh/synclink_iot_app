-- 防虛假 SN：設備可選填 chip_id（ESP32 Efuse 晶片唯一識別碼，硬體燒死，無法軟體偽造）
-- 同一 chip_id 僅能綁定一筆設備；MAC 可改、chip_id 不可改，用於防重複註冊／逃費
-- 部署前請執行本 migration（./scripts/migration/db_migration.sh），否則設備綁定/列表會因缺少 chip_id 欄位而失敗

ALTER TABLE devices ADD COLUMN IF NOT EXISTS chip_id VARCHAR(64) DEFAULT NULL;
CREATE UNIQUE INDEX IF NOT EXISTS idx_devices_chip_id ON devices(chip_id) WHERE chip_id IS NOT NULL;
COMMENT ON COLUMN devices.chip_id IS 'ESP32 Efuse Chip ID（選填）；同一 chip_id 僅能綁定一設備，防 MAC 偽造重複註冊';

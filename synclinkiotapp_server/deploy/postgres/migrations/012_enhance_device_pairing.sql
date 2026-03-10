-- Migration 012: 增強設備配對功能（device_pair.md 設計）
-- 加入 Product ID、使用者自訂名稱、配對狀態追蹤

-- 1. 增加欄位到 devices 表
ALTER TABLE devices 
  ADD COLUMN IF NOT EXISTS product_id VARCHAR(50),          -- 產品型號 ID（如 TH-001）
  ADD COLUMN IF NOT EXISTS display_name VARCHAR(100),       -- 使用者自訂名稱（如「北側窗戶」）
  ADD COLUMN IF NOT EXISTS pairing_method VARCHAR(20),      -- 配對方式：ap, ble, qrcode, manual
  ADD COLUMN IF NOT EXISTS last_seen_at TIMESTAMP;          -- 最後上線時間

-- 2. 更新 status 約束以支援新狀態（pending, activating, active, suspended, offline）
ALTER TABLE devices DROP CONSTRAINT IF EXISTS devices_status_check;
ALTER TABLE devices ADD CONSTRAINT devices_status_check 
  CHECK (status IN ('pending', 'activating', 'bound', 'active', 'suspended', 'offline'));
COMMENT ON COLUMN devices.status IS '設備狀態：pending（待激活）, activating（激活中）, bound（已綁定）, active（已激活）, suspended（已停用）, offline（離線）';
COMMENT ON COLUMN devices.product_id IS '產品型號 ID（如 TH-001 = 溫濕度感測器 A 型）';
COMMENT ON COLUMN devices.display_name IS '使用者自訂設備名稱（如「北側窗戶」、「臥室溫度計」）';
COMMENT ON COLUMN devices.pairing_method IS '配對方式：ap（AP 熱點）, ble（藍牙）, qrcode（掃碼）, manual（手動輸入 SN）';
COMMENT ON COLUMN devices.last_seen_at IS '設備最後上線時間（auth 或發布 MQTT 時更新）';

-- 3. 建立 device_products 表（產品型號數據庫，對應 device_pair.md 的 Product Database）
CREATE TABLE IF NOT EXISTS device_products (
  id SERIAL PRIMARY KEY,
  product_id VARCHAR(50) UNIQUE NOT NULL,                   -- 產品 ID（如 TH-001）
  product_name VARCHAR(100) NOT NULL,                       -- 產品名稱（如「超值牌溫濕度計」）
  description TEXT,                                         -- 產品描述
  icon_url VARCHAR(255),                                    -- 圖標 URL
  default_capabilities JSONB NOT NULL DEFAULT '[]',         -- 預設 capabilities
  is_active BOOLEAN DEFAULT true,                           -- 是否啟用
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

COMMENT ON TABLE device_products IS '產品型號數據庫（Product Database）：定義各產品的規格、圖標、預設 capabilities';
COMMENT ON COLUMN device_products.product_id IS '產品型號 ID（如 TH-001 = 溫濕度感測器）';
COMMENT ON COLUMN device_products.default_capabilities IS '預設 capabilities（JSON 陣列），設備註冊時可選用';

-- 4. 插入範例產品型號（對應 device_pair.md 的溫濕度感測器範例）
INSERT INTO device_products (product_id, product_name, description, default_capabilities) 
VALUES 
  ('TH-001', '超值牌溫濕度計', '基礎型溫濕度感測器，範圍 0-60°C，濕度 0-100%', 
   '[{"name":"temp","unit":"°C","type":"float","label":"環境溫度"},{"name":"humi","unit":"%","type":"float","label":"相對濕度"}]'::jsonb),
  ('TH-PRO', '專業版溫濕度計', '專業型溫濕度 + CO2 感測器', 
   '[{"name":"temp","unit":"°C","type":"float","label":"環境溫度"},{"name":"humi","unit":"%","type":"float","label":"相對濕度"},{"name":"co2","unit":"ppm","type":"int","label":"二氧化碳"}]'::jsonb),
  ('CUSTOM', '自訂設備', '使用者自訂或未知型號設備', '[]'::jsonb)
ON CONFLICT (product_id) DO NOTHING;

-- 5. 建立索引
CREATE INDEX IF NOT EXISTS idx_devices_product_id ON devices(product_id);
CREATE INDEX IF NOT EXISTS idx_devices_display_name ON devices(display_name);
CREATE INDEX IF NOT EXISTS idx_devices_last_seen ON devices(last_seen_at DESC);
CREATE INDEX IF NOT EXISTS idx_devices_user_status ON devices(user_id, status);

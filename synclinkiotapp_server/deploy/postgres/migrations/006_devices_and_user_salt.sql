-- 設備註冊與衍生金鑰（Designed.md：App 綁定 + 設備身分認證）
-- users: 每帳號獨立 user_salt（32 位元隨機，HMAC 衍生 device_secret）
-- devices: sn、user_id、capabilities (JSONB)、status

-- 1. users 表新增 user_salt（每個帳號獨立 32 位元隨機字串，存 hex 64 字元）
ALTER TABLE users ADD COLUMN IF NOT EXISTS user_salt VARCHAR(64) DEFAULT NULL;
COMMENT ON COLUMN users.user_salt IS '帳戶級別鹽值，用 HMAC-SHA256(user_salt, sn) 衍生 device_secret；若無則綁定時生成';

-- 2. devices 表
CREATE TABLE IF NOT EXISTS devices (
    id BIGSERIAL PRIMARY KEY,
    sn VARCHAR(64) NOT NULL UNIQUE,           -- ESP32 MAC 地址（設備序號）
    user_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    model VARCHAR(128) DEFAULT NULL,           -- 晶片型號，如 ESP32-S3-DevKit
    capabilities JSONB DEFAULT '[]'::jsonb,    -- 物模型：[{"name":"temperature","unit":"°C","type":"float"},...]
    status VARCHAR(20) NOT NULL DEFAULT 'bound' CHECK (status IN ('bound', 'active', 'suspended')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_devices_user ON devices(user_id);
CREATE INDEX IF NOT EXISTS idx_devices_sn ON devices(sn);
CREATE INDEX IF NOT EXISTS idx_devices_status ON devices(status);

COMMENT ON TABLE devices IS '設備註冊表：App 綁定後建立，設備端 auth 時可更新 capabilities';

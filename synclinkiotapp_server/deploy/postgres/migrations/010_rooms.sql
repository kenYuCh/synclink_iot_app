-- 廠區／位置分區（Factory Room）：用戶可建立位置地區，並將設備歸屬到指定位置
-- rooms: 位置地區（名稱、描述、所屬用戶）
-- devices: 新增 room_id 關聯（可選，未設定則不屬於任何廠區）

-- 1. rooms 表
CREATE TABLE IF NOT EXISTS rooms (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    name VARCHAR(128) NOT NULL,
    description TEXT DEFAULT NULL,
    sort_order INT NOT NULL DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_rooms_user ON rooms(user_id);
COMMENT ON TABLE rooms IS '廠區／位置分區：用戶建立位置地區，設備可歸屬到指定位置';

-- 2. devices 表新增 room_id（可選）
ALTER TABLE devices ADD COLUMN IF NOT EXISTS room_id BIGINT REFERENCES rooms(id) ON DELETE SET NULL;
CREATE INDEX IF NOT EXISTS idx_devices_room ON devices(room_id);
COMMENT ON COLUMN devices.room_id IS '設備所屬廠區／位置；NULL 表示未設定位置';

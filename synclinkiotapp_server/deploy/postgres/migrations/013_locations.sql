-- locations: 廠區（rooms = factory）底下的細分位置（Location）
-- 目的：設備可同時被分類到 factory(rooms) 與 location(locations)
--
-- 1) locations 表：隸屬 rooms，並且隸屬同一 user
CREATE TABLE IF NOT EXISTS locations (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    room_id BIGINT NOT NULL REFERENCES rooms(id) ON DELETE CASCADE,
    name VARCHAR(128) NOT NULL,
    description TEXT DEFAULT NULL,
    sort_order INT NOT NULL DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_locations_user ON locations(user_id);
CREATE INDEX IF NOT EXISTS idx_locations_room ON locations(room_id);
CREATE UNIQUE INDEX IF NOT EXISTS uniq_locations_room_name ON locations(room_id, name);

COMMENT ON TABLE locations IS '廠區位置（Location）：隸屬 rooms(factory)，用於更細分的設備分類';
COMMENT ON COLUMN locations.room_id IS '所屬廠區（rooms）';

-- 2) devices 表新增 location_id（可選）
ALTER TABLE devices ADD COLUMN IF NOT EXISTS location_id BIGINT REFERENCES locations(id) ON DELETE SET NULL;
CREATE INDEX IF NOT EXISTS idx_devices_location ON devices(location_id);
COMMENT ON COLUMN devices.location_id IS '設備所屬位置（Location）；NULL 表示未設定位置';


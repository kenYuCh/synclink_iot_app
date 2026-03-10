-- rules engine: user-defined automation rules
-- 목적：當某設備測量點達到條件時，後端執行控制器操作（MQTT publish），並記錄事件供 App 顯示通知

CREATE TABLE IF NOT EXISTS rules (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,

    name VARCHAR(128) NOT NULL,
    enabled BOOLEAN NOT NULL DEFAULT TRUE,
    severity VARCHAR(16) NOT NULL DEFAULT 'warning', -- info | warning | danger

    -- scope: device / room(factory) / location / all
    scope_type VARCHAR(32) NOT NULL DEFAULT 'device',
    device_sn VARCHAR(64) DEFAULT NULL,
    room_id BIGINT DEFAULT NULL REFERENCES rooms(id) ON DELETE SET NULL,
    location_id BIGINT DEFAULT NULL REFERENCES locations(id) ON DELETE SET NULL,

    -- priority: bigger first; tie-breaker by sort_order (smaller first = higher in list)
    priority INT NOT NULL DEFAULT 0,
    sort_order INT NOT NULL DEFAULT 0,
    stop_on_match BOOLEAN NOT NULL DEFAULT TRUE,
    cooldown_seconds INT NOT NULL DEFAULT 120,

    -- conditions/actions as JSONB arrays (future-proof for multiple conditions/actions)
    -- conditions: [ { "metric_key":"temp", "op":"between", "min":29.5, "max":30.5 } ]
    -- actions: [ { "target_sn":"F09E...", "command_key":"relay", "payload":{"value":1}, "qos":1, "retain":false } ]
    conditions JSONB NOT NULL DEFAULT '[]'::jsonb,
    actions JSONB NOT NULL DEFAULT '[]'::jsonb,

    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_rules_user ON rules(user_id);
CREATE INDEX IF NOT EXISTS idx_rules_device_sn ON rules(device_sn);
CREATE INDEX IF NOT EXISTS idx_rules_room ON rules(room_id);
CREATE INDEX IF NOT EXISTS idx_rules_location ON rules(location_id);
CREATE INDEX IF NOT EXISTS idx_rules_enabled ON rules(enabled);

-- rule state: for cooldown / last trigger time
CREATE TABLE IF NOT EXISTS rule_state (
    rule_id BIGINT PRIMARY KEY REFERENCES rules(id) ON DELETE CASCADE,
    last_triggered_at TIMESTAMP WITH TIME ZONE DEFAULT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- rule trigger events (for App notification/pagination)
CREATE TABLE IF NOT EXISTS rule_events (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    rule_id BIGINT NOT NULL REFERENCES rules(id) ON DELETE CASCADE,
    device_sn VARCHAR(64) NOT NULL,
    metric_key VARCHAR(64) DEFAULT NULL,
    value DOUBLE PRECISION DEFAULT NULL,
    level VARCHAR(16) NOT NULL DEFAULT 'info', -- info | warning | danger
    reason TEXT DEFAULT NULL,
    action_summary TEXT DEFAULT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_rule_events_user_time ON rule_events(user_id, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_rule_events_rule_time ON rule_events(rule_id, created_at DESC);

COMMENT ON TABLE rules IS '規則引擎：條件達成時執行控制器操作（MQTT publish）';
COMMENT ON TABLE rule_events IS '規則觸發事件：供 App 顯示通知列表與追蹤';


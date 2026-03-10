-- 登入日誌（時序表）：用戶 A 在 14:05 從台北登入，使用 Token_ID_X
CREATE TABLE IF NOT EXISTS login_logs (
    time        TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    user_id     BIGINT NOT NULL,
    token_id    TEXT NOT NULL,
    client_ip   TEXT,
    region      TEXT
);

SELECT create_hypertable('login_logs', 'time', if_not_exists => TRUE);

CREATE INDEX IF NOT EXISTS idx_login_logs_user_time ON login_logs (user_id, time DESC);

COMMENT ON TABLE login_logs IS '登入日誌：用戶、Token ID、時間、IP、地區';

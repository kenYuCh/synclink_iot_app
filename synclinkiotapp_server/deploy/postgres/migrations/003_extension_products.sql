-- Extension 訂閱：客戶可額外訂閱單一局部功能（約 15 元/月）
-- extension_products：GM 管理，定義可加購的功能與單價
CREATE TABLE IF NOT EXISTS extension_products (
    id SERIAL PRIMARY KEY,
    feature_key VARCHAR(64) NOT NULL UNIQUE,  -- 例：report_export, api_access
    name VARCHAR(100) NOT NULL,                -- 顯示名稱
    description TEXT,
    price_monthly DECIMAL(10, 2) NOT NULL DEFAULT 15.00,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_extension_products_active ON extension_products(is_active);

-- user_extension_subscriptions：用戶已購買的 extension（依到期日自動失效）
CREATE TABLE IF NOT EXISTS user_extension_subscriptions (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    feature_key VARCHAR(64) NOT NULL,
    product_id INTEGER REFERENCES extension_products(id) ON DELETE SET NULL,
    price_monthly DECIMAL(10, 2) NOT NULL,
    start_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    end_at TIMESTAMPTZ NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'expired', 'cancelled')),
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_user_ext_user ON user_extension_subscriptions(user_id);
CREATE INDEX IF NOT EXISTS idx_user_ext_feature ON user_extension_subscriptions(feature_key);
CREATE INDEX IF NOT EXISTS idx_user_ext_end ON user_extension_subscriptions(end_at);

-- 預設 extension 產品（可選，GM 可再新增）
INSERT INTO extension_products (feature_key, name, description, price_monthly) VALUES
    ('report_export', '報表匯出', '可匯出歷史報表', 15.00),
    ('api_access', 'API 存取', '開放 API 呼叫', 15.00),
    ('device_share', '設備共享', '與他人共享設備', 15.00),
    ('history_days', '歷史延長', '延長歷史保留天數', 15.00)
ON CONFLICT (feature_key) DO NOTHING;

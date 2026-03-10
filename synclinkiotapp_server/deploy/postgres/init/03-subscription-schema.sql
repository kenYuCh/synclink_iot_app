-- 訂閱機制 Schema
-- 對應 Designed.md：SaaS 訂閱機制、個人/家族/企業訂閱

-- 訂閱方案表（定義產品等級）
CREATE TABLE IF NOT EXISTS subscription_plans (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE, -- 個人版, 家族版, 企業版
    description TEXT,
    max_members INTEGER NOT NULL DEFAULT 1, -- 最大成員數
    max_devices INTEGER DEFAULT NULL, -- 最大設備數（NULL 表示無限制）
    features JSONB NOT NULL DEFAULT '{}', -- 功能列表：{"a_rules": true, "device_share": true, "history_days": 365}
    price_monthly DECIMAL(10, 2) DEFAULT 0, -- 月費
    price_quarterly DECIMAL(10, 2) DEFAULT 0, -- 季費（3 個月）
    price_half_yearly DECIMAL(10, 2) DEFAULT 0, -- 半年費（6 個月）
    price_yearly DECIMAL(10, 2) DEFAULT 0, -- 年費（12 個月）
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_plans_active ON subscription_plans(is_active);

-- 優惠方案表（依方案 + 週期 + 有效期間，例：個人版年繳 3000→2100）
CREATE TABLE IF NOT EXISTS subscription_promotions (
    id SERIAL PRIMARY KEY,
    plan_id INTEGER NOT NULL REFERENCES subscription_plans(id) ON DELETE CASCADE,
    duration_months INTEGER NOT NULL CHECK (duration_months IN (1, 3, 6, 12)), -- 1月/3季/6半年/12年
    name VARCHAR(100), -- 例：年繳優惠
    original_price DECIMAL(10, 2) NOT NULL, -- 原價（顯示用）
    promo_price DECIMAL(10, 2) NOT NULL,     -- 優惠價（實際收費）
    start_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP, -- 開始時間
    end_at TIMESTAMP WITH TIME ZONE,          -- 結束時間（NULL = 長期有效需另欄位或設很遠）
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_promotions_plan_duration ON subscription_promotions(plan_id, duration_months);
CREATE INDEX IF NOT EXISTS idx_promotions_dates ON subscription_promotions(start_at, end_at);

-- 訂閱主表（紀錄誰買了什麼）
CREATE TABLE IF NOT EXISTS subscriptions (
    id BIGSERIAL PRIMARY KEY,
    plan_id INTEGER NOT NULL REFERENCES subscription_plans(id) ON DELETE RESTRICT,
    owner_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE, -- 購買者（戶長）
    org_id BIGINT REFERENCES organizations(id) ON DELETE SET NULL, -- 企業訂閱綁定組織
    status VARCHAR(20) NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'expired', 'cancelled', 'suspended')),
    start_date TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    end_date TIMESTAMP WITH TIME ZONE NOT NULL, -- 到期日
    auto_renew BOOLEAN DEFAULT FALSE, -- 自動續約
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_subscriptions_owner ON subscriptions(owner_id);
CREATE INDEX IF NOT EXISTS idx_subscriptions_org ON subscriptions(org_id);
CREATE INDEX IF NOT EXISTS idx_subscriptions_status ON subscriptions(status);
CREATE INDEX IF NOT EXISTS idx_subscriptions_dates ON subscriptions(start_date, end_date);

-- 訂閱成員表（核心連結點：誰可以使用這筆訂閱）
CREATE TABLE IF NOT EXISTS subscription_members (
    id BIGSERIAL PRIMARY KEY,
    subscription_id BIGINT NOT NULL REFERENCES subscriptions(id) ON DELETE CASCADE,
    user_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    role VARCHAR(20) NOT NULL DEFAULT 'member' CHECK (role IN ('owner', 'admin', 'member')), -- owner=購買者, admin=管理員, member=一般成員
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(subscription_id, user_id) -- 防止重複加入
);

CREATE INDEX IF NOT EXISTS idx_sub_members_sub ON subscription_members(subscription_id);
CREATE INDEX IF NOT EXISTS idx_sub_members_user ON subscription_members(user_id);
CREATE INDEX IF NOT EXISTS idx_sub_members_role ON subscription_members(role);

-- 預設訂閱方案（月 / 季 / 半年 / 年）
INSERT INTO subscription_plans (name, description, max_members, max_devices, features, price_monthly, price_quarterly, price_half_yearly, price_yearly) VALUES
    (
        '個人版',
        '適合個人用戶使用',
        1,
        10,
        '{"a_rules": true, "device_share": false, "history_days": 30, "report_export": false}'::jsonb,
        99.00,
        282.00,
        534.00,
        990.00
    ),
    (
        '家族版',
        '適合家庭用戶，最多 5 人共享',
        5,
        50,
        '{"a_rules": true, "device_share": true, "history_days": 365, "report_export": true}'::jsonb,
        299.00,
        851.00,
        1615.00,
        2990.00
    ),
    (
        '企業版',
        '適合企業使用，基於組織架構自動繼承',
        999,
        NULL,
        '{"a_rules": true, "device_share": true, "history_days": 365, "report_export": true, "api_access": true}'::jsonb,
        999.00,
        2847.00,
        5395.00,
        9990.00
    )
ON CONFLICT (name) DO NOTHING;

-- 訂閱到期由後端 runExpiryTicker 每小時批次更新 status，不在此設觸發器（避免 INSERT 時觸發 UPDATE 造成遞迴 stack depth exceeded）

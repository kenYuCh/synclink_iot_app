-- 優惠方案表（依方案 + 週期 + 有效期間）
CREATE TABLE IF NOT EXISTS subscription_promotions (
    id SERIAL PRIMARY KEY,
    plan_id INTEGER NOT NULL REFERENCES subscription_plans(id) ON DELETE CASCADE,
    duration_months INTEGER NOT NULL CHECK (duration_months IN (1, 3, 6, 12)),
    name VARCHAR(100),
    original_price DECIMAL(10, 2) NOT NULL,
    promo_price DECIMAL(10, 2) NOT NULL,
    start_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    end_at TIMESTAMP WITH TIME ZONE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_promotions_plan_duration ON subscription_promotions(plan_id, duration_months);
CREATE INDEX IF NOT EXISTS idx_promotions_dates ON subscription_promotions(start_at, end_at);

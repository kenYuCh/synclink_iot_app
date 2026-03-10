-- 設備配額：基礎額度 + 加購額度（Designed.md 基礎套餐 + 按量加購）
-- 總配額 = plan.base_device_limit + subscription.extra_device_count

-- 1. 方案定義表：內建設備數、加購單價
ALTER TABLE subscription_plans
  ADD COLUMN IF NOT EXISTS base_device_limit INTEGER DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS extra_device_price DECIMAL(10, 2) DEFAULT NULL;

COMMENT ON COLUMN subscription_plans.base_device_limit IS '方案內建設備數（如個人版 3 台）；NULL 表示無上限';
COMMENT ON COLUMN subscription_plans.extra_device_price IS '額外一台設備加購單價（元/月）；NULL 表示協議定價';

-- 回填：個人版 3 台 / 2.0 元，家族版 15 台 / 1.5 元，企業版 100 台 / 協議定價
UPDATE subscription_plans SET base_device_limit = 3,  extra_device_price = 2.0  WHERE name = '個人版' AND base_device_limit IS NULL;
UPDATE subscription_plans SET base_device_limit = 15, extra_device_price = 1.5  WHERE name = '家族版' AND base_device_limit IS NULL;
UPDATE subscription_plans SET base_device_limit = 100, extra_device_price = NULL WHERE name = '企業版' AND base_device_limit IS NULL;

-- 若未有 name 對應，用 max_devices 回填 base_device_limit（不覆寫 extra_device_price，企業版保持 NULL）
UPDATE subscription_plans
SET base_device_limit = COALESCE(base_device_limit, max_devices, 999)
WHERE base_device_limit IS NULL;

-- 2. 訂閱實例表：用戶加購的設備額度
ALTER TABLE subscriptions
  ADD COLUMN IF NOT EXISTS extra_device_count INTEGER NOT NULL DEFAULT 0;

COMMENT ON COLUMN subscriptions.extra_device_count IS '用戶額外加購的設備額度數量';

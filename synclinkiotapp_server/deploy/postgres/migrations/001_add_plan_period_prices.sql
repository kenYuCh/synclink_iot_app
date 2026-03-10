-- 訂閱方案：新增月/季/半年/年價格欄位（既有 DB 執行此檔即可）
ALTER TABLE subscription_plans ADD COLUMN IF NOT EXISTS price_quarterly DECIMAL(10, 2) DEFAULT 0;
ALTER TABLE subscription_plans ADD COLUMN IF NOT EXISTS price_half_yearly DECIMAL(10, 2) DEFAULT 0;

-- 更新既有方案預設值（可選，依實際定價調整）
UPDATE subscription_plans SET price_quarterly = price_monthly * 3 * 0.95 WHERE price_quarterly = 0 AND price_monthly > 0;
UPDATE subscription_plans SET price_half_yearly = price_monthly * 6 * 0.90 WHERE price_half_yearly = 0 AND price_monthly > 0;

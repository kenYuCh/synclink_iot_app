-- 移除會造成遞迴的觸發器（INSERT 時觸發 UPDATE subscriptions 會再次觸發同一 trigger → stack depth exceeded）
-- 過期訂閱改由後端 runExpiryTicker 每小時批次更新
DROP TRIGGER IF EXISTS check_subscription_expiry ON subscriptions;
DROP FUNCTION IF EXISTS update_subscription_status();

# system_iot_design.md 實作對照

## 1. MQTTs 模組 ✅
- Topic: `devices/{authUserId}/telemetry`、`devices/{authUserId}/op`
- 格式: `{ type, sn, target, payload, ts }`，payload 僅含測量參數
- `sendDeviceOp` 由 client 發送控制，server 轉發至 MQTT

## 2. Subscription 方案訂閱 ✅
- `SubscriptionPlan`: basePointLimit, extraPointPrice
- `Subscription`: 使用者訂閱、點數、費用
- `getBillingSummary`: 取得計費摘要

## 3. 信用卡綁定
- 待整合第三方支付 (Stripe 等)

## 4. Rule 規則引擎 ✅

### Model 設計 (已存在)
- `AutomationRule`: 主規則，含 authUserId
- `RuleSensorTriggerModel`: 測量點觸發
- `RuleTimerModel`: 定時
- `RuleScheduleModel`: 一週排程
- `RuleManualTaskModel`: 手動任務

### Endpoint
- `getMyRules`: 取得當前使用者規則
- `createRule`: 新增 (含子模型)
- `updateRule`: 更新
- `deleteRule`: 刪除
- `toggleRule`: 切換啟用

## 5. Activity ✅
- `UserStreamEvent.type`: `rule_trigger`、`rule_op`（待 Rule 引擎實作推送）
- Activity 頁面訂閱 `watchMyStream`，過濾 rule_trigger/rule_op

## 執行順序
```bash
cd synclinkiotapp/synclinkiotapp_server
serverpod generate
serverpod create-migration
dart run bin/main.dart --apply-migrations
```

**注意**: 新增 `rule` endpoint 與 `AutomationRule.authUserId` 後，`client.rule` 與規則 CRUD 需在 `serverpod generate` 後才會生效。Flutter 端會出現 `client.rule` 未定義錯誤，直到完成 generate。

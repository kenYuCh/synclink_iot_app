import 'dart:convert';
import 'package:serverpod/serverpod.dart';
import 'package:synclinkiotapp_server/src/future_calls/helper_call.dart';
import 'package:synclinkiotapp_server/src/future_calls/rule_engine_call.dart';
import 'package:synclinkiotapp_server/src/generated/protocol.dart';
import 'package:synclinkiotapp_server/src/mqtts/mqtts_telemetry_bridge.dart';

const String tagCallName = "CallSensor";
/*
假設數據
Sensor Feature Name(temp or humidity...)
Above / Under Ａctuator Options(多選): featureName/featureName
Above / Under Threshold  -> 32.5/22.3
Above / Under Operator   -> ThresholdOperator.greaterThan / ThresholdOperator.lessThanOrEqual
如果 Operator 選 between，就會有 min, max

*/
// 每日都會運行
Future<void> handleSensorTrigger(
    Session session,
    AutomationRule myRule,
    DateTime now) async {
    
    final ruleId = myRule.id!;
    final trg = myRule.sensorTrigger;
    const ruleType = 'sensorTrigger';
    if (trg == null) return;

    if (!myRule.enabled) {
      print('🛑 [$tagCallName: ${myRule.displayName}] 規則已停用，終止感測器監控。');
      await StateManager.clearAll(session, ruleId, ruleType);
      return;
    }

    // 1. 獲取感測器數值
    final serial = trg.sensorOptions.serial;
    final featureName = trg.sensorOptions.featureName;
    if (serial.isEmpty || featureName.isEmpty) {
      print('⚠️ [$tagCallName: ${myRule.displayName}] 配置錯誤：缺少感測器序號或特徵名。');
      return;
    }
    // 取得最新一筆數據 
    final point = await ActiveServicePoint.db.findFirstRow(
      session, 
      where: (t) => t.device.sn.equals(serial) & t.feature.name.equals(featureName),
    );

    if(point == null || !point.isPaid) {
      print('🛑 [$tagCallName: ${myRule.displayName}] 規則已停用，終止感測器監控。');
      await StateManager.clearAll(session, ruleId, ruleType);
      return;
    }

    final double? lastValue = double.tryParse(point.lastValue ?? '');
    if (lastValue == null) {
      // 數據無效時，我們不終止任務，而是等待下一棒，以免感測器暫時離線導致規則永久失效
      await session.serverpod.futureCallWithDelay(ruleScheduleCallName, myRule, const Duration(seconds: 10), // 每 10 秒檢查一次數據變化
      );
      return;
    }

    print('🔎 [$tagCallName: ${myRule.displayName}] 當前值: $lastValue (SN: $serial), AboveThres: ${trg.aboveThreshold}, UnderThres: ${trg.underThreshold}');


    // 2. 判定邏輯狀態
    bool isAboveMatch = _evaluateThreshold(lastValue, trg.aboveOp.op, trg.aboveThreshold, trg.aboveThresholdMin, trg.aboveThresholdMax);
    bool isUnderMatch = _evaluateThreshold(lastValue, trg.underOp.op, trg.underThreshold, trg.underThresholdMin, trg.underThresholdMax);

    // 3. 獲取快取狀態 (避免重複發送 MQTT)
    final stateKey = CacheKeys.state(ruleId, ruleType);
    final holder = await session.caches.global.get<StringHolder>(stateKey);
    String lastProcessedStatus = holder?.value ?? 'NONE';

    // --- 核心邏輯：雙向切換 ---
    if (isAboveMatch) {
      if (lastProcessedStatus != 'ABOVE') {
        print('🔥 [$tagCallName: ${myRule.displayName}] 符合 ABOVE...');
        await executeRelayActions(session, trg.aboveRelayOptions, 'ON', ruleType);
        await executeRelayActions(session, trg.underRelayOptions, 'OFF', ruleType);
        await session.caches.global.put(stateKey, StringHolder(value: 'ABOVE'));
      }
    } else if (isUnderMatch) {
      if (lastProcessedStatus != 'UNDER') {
        print('❄️ [$tagCallName: ${myRule.displayName}] 符合 UNDER...');
        await executeRelayActions(session, trg.underRelayOptions, 'ON', ruleType);
        await executeRelayActions(session, trg.aboveRelayOptions, 'OFF', ruleType);
        await session.caches.global.put(stateKey, StringHolder(value: 'UNDER'));
      }
    } else {
      // 🚩 只有在「既不符合 Above 也不符合 Under」時，才執行全關
      if (lastProcessedStatus != 'NONE') {
        print('⚪ [$tagCallName: ${myRule.displayName}] 數值回到中間死區，關閉所有關聯設備。');
        await executeRelayActions(session, trg.aboveRelayOptions, 'OFF', ruleType);
        await executeRelayActions(session, trg.underRelayOptions, 'OFF', ruleType);
        await session.caches.global.put(stateKey, StringHolder(value: 'NONE'));
      }
    }
    // 5. 🚩 重要：維持鎖定並預約下一棒
    // 確保 lock 始終為 RUNNING，這樣 Scanner 就不會闖進來重複發動
    await session.caches.global.put(
      CacheKeys.lock(ruleId, ruleType), 
      StringHolder(value: RuleStatus.running)
    );

    await session.serverpod.futureCallWithDelay(
      ruleScheduleCallName,
      myRule,
      const Duration(seconds: 5), // 每 10 秒檢查一次數據變化
    );
}


/// 通用閾值判定邏輯
bool _evaluateThreshold(double val, ThresholdOperator op, double? threshold, double? min, double? max) {
  switch (op) {
    case ThresholdOperator.greaterThan:
      return threshold != null && val > threshold;
    case ThresholdOperator.greaterThanOrEqual:
      return threshold != null && val >= threshold;
    case ThresholdOperator.equal:
      return threshold != null && val == threshold;
    case ThresholdOperator.lessThanOrEqual:
      return threshold != null && val <= threshold;
    case ThresholdOperator.lessThan:
      return threshold != null && val < threshold;
    case ThresholdOperator.between:
      return min != null && max != null && val >= min && val <= max;
    case ThresholdOperator.outside:
      return min != null && max != null && (val < min || val > max);
    default: return false;
  }
}

Future<void> executeRelayActions(
  Session session,
  List<SensorTriggerOption>? relayOptions,
  String action,
  String callType,
) async {
  if (relayOptions == null || relayOptions.isEmpty) return;
  for (var opt in relayOptions) {
    print('📢 [$tagCallName][ACTION] SN: ${opt.serial} | Target: ${opt.featureName} | Action: $action');
    
    TelemetryIngestBridge.instance!.publishOp(
      session.sessionId,
      jsonEncode({
        'type': callType,
        'sn': opt.serial,
        'target': opt.featureName,
        'ts': DateTime.now().toIso8601String(),
        'payload': {
          "ref_action": action,
          "mode": "3", // Sensor Trigger Mode
        },
      }),
    );
  }
}









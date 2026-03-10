import 'dart:convert';
import 'package:serverpod/serverpod.dart';
import 'package:synclinkiotapp_server/src/future_calls/helper_call.dart';
import 'package:synclinkiotapp_server/src/future_calls/rule_engine_call.dart';
import 'package:synclinkiotapp_server/src/generated/protocol.dart';
import 'package:synclinkiotapp_server/src/mqtts/mqtts_telemetry_bridge.dart';




// 每日都會運行
Future<void> handleTimer(
    Session session,
    AutomationRule myRule,
    DateTime now) async {
    // 
    final ruleId = myRule.id!;
    final timer = myRule.timer;
    // 找不到符合的排程
    if (timer == null || timer.startTime == null || timer.stopTime == null) {
      print('🛑 [Rule:${myRule.displayName}] Timer 配置缺失。');
      await StateManager.clearAll(session, ruleId, 'timer');
      return;
    }

    // 檢查鎖定狀態
    final lockKey = CacheKeys.lock(ruleId, 'timer');
    final stateKey = CacheKeys.state(ruleId, 'timer');

    // 1. 檢查是否在總體時段內 (start_time ~ stop_time)
    bool inTotalRange = isSimpleTimeInRange(
      now, timer.startTime, timer.stopTime,
    );

    if (!inTotalRange) {
      // 超過 stop_time，執行最後一次關閉並進入 IDLE
      final lockHolder = await StateManager.checkExistLock(session, ruleId, 'timer');
      if (lockHolder?.value == RuleStatus.running) {
        print('🏁 [Rule:${myRule.displayName}] 已達停止時間 ${timer.stopTime}，結束任務。');
        await executeTimerActions(
          myRule.authUserId,
          timer,
          RuleStatus.off,
          'timer_call',
        );
        await StateManager.setIDLE(session, lockKey);
      }
      return;
    }

    // 2. 判斷現在應該是 ON 還是 OFF
    // 這裡我們使用「快取狀態」來做 Toggle 接力
    final stateHolder = await session.caches.global.get<StringHolder>(stateKey);
    String lastState = stateHolder?.value ?? RuleStatus.off;

    // 狀態切換邏輯
    String newState;
    int nextDelay;

    if (lastState == RuleStatus.off) {
      // 如果現在是關閉，則轉為開啟
      newState = RuleStatus.on;
      nextDelay = timer.duration ?? 5; // 開啟持續 duration 秒
    } else {
      // 如果現在是開啟，則轉為關閉
      newState = RuleStatus.off;
      // 這裡需要一個休息時間（間隔），若模型沒給，我們暫定 5 秒，避免無線循環導致炸掉
      nextDelay = timer.interval ?? 5;
    }

    print('⚡ [Timer:${myRule.displayName}] 狀態切換: $lastState -> $newState (持續 $nextDelay 秒)');

    // 3. 執行動作並更新狀態
    await executeTimerActions(myRule.authUserId, timer, newState, 'timer_call');
    // 更新快取狀態
    await session.caches.global.put(stateKey, StringHolder(value: newState));
    // 更新鎖定狀態
    await StateManager.setRunning(session, lockKey);

    // 4. 預約下一棒 (遞迴直到超過 stop_time)
    await session.serverpod.futureCallWithDelay(
      ruleScheduleCallName,
      myRule,
      Duration(seconds: nextDelay),
    );
}


// MQTTs Publish Message
Future<void> executeTimerActions(
  UuidValue authUserId,
  RuleTimerModel timerModel,
  String action,
  String callType,
) async {
  if (timerModel.relayOptions == null) return;
  for (var opt in timerModel.relayOptions!) {
    TelemetryIngestBridge.instance!.publishOp(
      authUserId,
      jsonEncode({
        'type': callType,
        'sn': opt.serial,
        'target': opt.featureName,
        'ts': DateTime.now().toIso8601String(),
        'payload': {
          "ref_action": action,
          "mode": "2",
          'startTime': "${timerModel.startTime}",
          'stopTime': "${timerModel.stopTime}",
          'duration': "${timerModel.duration}",
          'interval': "${timerModel.interval}",
          'frequency': "${timerModel.frequency}",
        },
      }),
    );
  }
}









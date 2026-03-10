import 'dart:convert';
import 'package:serverpod/serverpod.dart';
import 'package:synclinkiotapp_server/src/future_calls/helper_call.dart';
import 'package:synclinkiotapp_server/src/future_calls/rule_engine_call.dart';
import 'package:synclinkiotapp_server/src/generated/protocol.dart';
import 'package:synclinkiotapp_server/src/mqtts/mqtts_telemetry_bridge.dart';

const String tagCallName = "CallSchedule";

Future<void> handleSchedule( Session session, AutomationRule myRule, DateTime now) async {
  final ruleId = myRule.id!;
  final todayName = getTodayEnum(now).name; 
  // 找出符合的排程且為啟動狀態。
  final schedule = myRule.schedule?.weekendOptions.firstWhere((opt) =>
        (opt.weekend?.op.name == todayName || opt.weekend?.op.name == 'EveryDay') && opt.enabled,
  );

  // 找不到符合的排程
  if (schedule == null) {
    print('🛑 [$tagCallName: ${myRule.displayName}] 今天 ($todayName) 沒有符合的排程。');
    await StateManager.clearAll(session, ruleId, 'schedule');
    return;
  }

  // 使用新 Function 獲取進度
  final progress = checkTaskProgress(
    now,
    schedule.startTime!,
    schedule.stopTime!,
    schedule.duration ?? 0,
    schedule.interval ?? 0,
    schedule.frequency ?? -1,
  );

  if (progress.isDone) {
    // 任務已完成
    final existingLock = await StateManager.checkExistLock(session, ruleId, 'schedule');
    if (existingLock?.value == RuleStatus.idle) {
      print("$tagCallName: Existing Lock: ${existingLock?.value}, 已經關閉過了，直接返回，不再執行任何動作");
      return; // 已經關閉過了，直接返回，不再執行任何動作
    }

    print('🛑 [$tagCallName: ${myRule.displayName}] 時段結束，執行關閉動作。');
    // 執行關閉動作
    await executeScheduleActions(
      myRule.authUserId,
      myRule.schedule?.relayOptions,
      schedule,
      RuleStatus.off,
      'schedule_call',
    );
    await StateManager.clearAll(session, ruleId, 'schedule');
    return;
  }

  // 任務未完成
  if (progress.currentCycle > 0) {
    print('🔍 [$tagCallName: ${myRule.displayName}] 目前循環次數: ${progress.currentCycle}, 總循環次數: ${schedule.frequency}');
  }

  // 檢查快取狀態
  final stateKey = CacheKeys.state(ruleId, 'schedule');
  final holder = await session.caches.global.get<StringHolder>(stateKey);
  String lastState = holder?.value ?? RuleStatus.off;

  // 狀態切換
  final newState = (lastState == RuleStatus.off)
      ? RuleStatus.on
      : RuleStatus.off;
  print('⚡ [$tagCallName: ${myRule.displayName}] 狀態切換: $lastState -> $newState');

  // 執行關閉動作
  await executeScheduleActions(
    myRule.authUserId,
    myRule.schedule?.relayOptions,
    schedule,
    newState,
    'schedule_call',
  );

  // 檢查鎖定狀態
  final lockKey = CacheKeys.lock(ruleId, 'schedule');
  await session.caches.global.put(stateKey, StringHolder(value: newState));
  await StateManager.setRunning(session, lockKey);
  
  int delaySeconds = (newState == RuleStatus.on)? (schedule.duration ?? 5) : (schedule.interval ?? 5);
  if (delaySeconds < 3) delaySeconds = 3;
  // 預約下一棒 (遞迴直到超過 stop_time)
  await session.serverpod.futureCallWithDelay(
    ruleScheduleCallName,
    myRule,
    Duration(seconds: delaySeconds),
  );
}










Future<void> executeScheduleActions(
  UuidValue authUserId,
  List<SensorTriggerOption>? options,
  ScheduleTimer schedule,
  String action,
  String callType,
) async {
  if (options == null) return;
  for (var opt in options) {
    print(
      '📢 [ACTION] SN: ${opt.serial} | Feature: ${opt.featureName} | Action: $action',
    );
    // 你的 MQTT 發送邏輯...
    TelemetryIngestBridge.instance!.publishOp(
      authUserId,
      jsonEncode({
        'type': callType,
        'sn': opt.serial,
        'target': opt.featureName,
        'ts': DateTime.now().toIso8601String(),
        'payload': {
          "ref_action": action,
          "mode": "${schedule.mode}",
          'startTime': "${schedule.startTime}",
          'stopTime': "${schedule.stopTime}",
          'duration': "${schedule.duration}",
          'interval': "${schedule.interval}",
          'frequency': "${schedule.frequency}",
          'weekend': "${schedule.weekend?.op.name}",
        },
      }),
    );
  }
}



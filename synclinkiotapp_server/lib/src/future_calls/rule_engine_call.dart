import 'dart:async';
import 'package:serverpod/serverpod.dart';
import 'package:synclinkiotapp_server/src/future_calls/helper_call.dart';
import 'package:synclinkiotapp_server/src/future_calls/rule_schedule_call.dart';
import 'package:synclinkiotapp_server/src/future_calls/rule_sensor_trigger_call.dart';
import 'package:synclinkiotapp_server/src/future_calls/rule_timer_call.dart';
import '../generated/protocol.dart';


const String ruleScheduleCallName = 'ruleScheduleEngineCall4';


class RuleScheduleEngineCall extends FutureCall<AutomationRule> {
  @override
  Future<void> invoke(Session session, AutomationRule? object) async {
    if (object?.id == null) return;

    final myRule = await AutomationRule.db.findById(session, object!.id!,
      include: AutomationRule.include(
        schedule: RuleScheduleModel.include(),
        timer: RuleTimerModel.include(),
        sensorTrigger: RuleSensorTriggerModel.include()
      ),
    );

  // 1. 如果規則被刪除或停用，徹底清除快取
    if (myRule == null || !myRule.enabled) {
      print('🛑 [RULE: ${myRule!.id}] 規則停用或不存在，清理所有快取。');
      await StateManager.clearAll(session, myRule.id!, 'schedule');
      await StateManager.clearAll(session, myRule.id!, 'timer');
      await StateManager.clearAll(session, myRule.id!, 'sensorTrigger');
      return;
    }

    final ruleType = getRuleTypeByCall(myRule);
    if (ruleType == null) return;
    // print('ruleType: $ruleType');

    // 🚩 核心：檢查參數是否被修改過
    bool hasChanged = await StateManager.isParameterChanged(session, myRule, ruleType);
    if (hasChanged) {
      print('🔄 [RULE: ${myRule.displayName}] 偵測到參數修改，重新刷新引擎狀態。');
      return;
    }
    // ---
    switch(ruleType) {
      case 'schedule':
        await handleSchedule(session, myRule, DateTime.now());
      break;
      case 'timer':
        await handleTimer(session, myRule, DateTime.now());
      break;
      case 'sensorTrigger': 
        await handleSensorTrigger(session, myRule, DateTime.now());
      break;
    }
  }
}




// 定時呼叫 Timer Engine
void callRuleEngine() async {
  Timer.periodic(const Duration(seconds: 10), (timer) async {
    var session = await Serverpod.instance.createSession();
    try {
      // 取得當前時間
      final now = DateTime.now();
      // 取得當前星期
      final String todayName = getTodayEnum(now).name;
      // 取得所有啟用的規則
      final activeRules = await AutomationRule.db.find(
        session,
        where: (t) => t.enabled.equals(true), // 只取得啟用的規則
        include: AutomationRule.include(
          schedule: RuleScheduleModel.include(),
          timer: RuleTimerModel.include(),
          manualTask: RuleManualTaskModel.include(),
          sensorTrigger: RuleSensorTriggerModel.include(),
        ),
      );
      // Loop Rules
      for (var rule in activeRules) {
        final String? ruleType = getRuleTypeByCall(rule);
        if (ruleType == null) continue;
        // 檢查鎖定狀態
        final existingLock = await StateManager.checkExistLock(session, rule.id!, ruleType);
        // 🚩 核心修復：指紋檢查邏輯
        // 如果已經在運行或閒置，檢查參數有沒有被改過
        if (existingLock != null) {
          bool hasChanged = await StateManager.isParameterChanged(session, rule, ruleType);
          if (hasChanged) {
            print('🔄 [Scanner] 偵測到 ${rule.displayName} 參數變更，強制解除舊鎖定並重新觸發。');
            await StateManager.clearAll(session, rule.id!, ruleType);
            // 解除後讓流程往下走，重新觸發 FutureCall
          } else {
            // 沒有變更且已有鎖定，則維持原樣跳過
            continue; 
          }
        }
        // --- 條件判定與發動 ---
        bool shouldTrigger = false;
        // -------------------------
        switch(ruleType) {
          case 'schedule': {
            // Loop Schedule Options(w1~w7)
            for (var opt in rule.schedule!.weekendOptions) {
              bool dayMatch = (opt.weekend?.op.name == todayName || opt.weekend?.op.name == 'EveryDay');
              bool timeMatch = isSimpleTimeInRange(now, opt.startTime, opt.stopTime);
              if (dayMatch && timeMatch && opt.enabled) {
                shouldTrigger = true;
                break;
              }
            }
          }
          break;
          case 'timer': {
            shouldTrigger = isSimpleTimeInRange(now, rule.timer!.startTime, rule.timer!.stopTime);
          }
          break;
          case 'sensorTrigger': {
            shouldTrigger = true;
          }
          break;
        }
        // ------------------------- 
        if (shouldTrigger) {
          print('🚀 [Scanner] 符合條件，啟動引擎: ${rule.displayName} ($ruleType)');
          // 1. 使用封裝好的管理員啟動引擎 (包含更新指紋、鎖定狀態、初始化 ON/OFF)
          await StateManager.startEngine(session, rule, ruleType);
          // 2. 正式發動任務鏈
          await session.serverpod.futureCallWithDelay(
            ruleScheduleCallName, rule, Duration.zero,
          );
        }
      }
    } catch (e) {
      print('❌ [Scanner Error] $e');
    } finally {
      await session.close();
    }
  });
}


void initializeFutureCalls(Serverpod server) async {
  server.registerFutureCall(RuleScheduleEngineCall(), ruleScheduleCallName);
  // 開發除錯用。
  var session = await server.createSession();
  await session.caches.global.clear();
  callRuleEngine();
}

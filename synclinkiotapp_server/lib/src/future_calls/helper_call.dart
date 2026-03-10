// 任務進度模型
import 'package:intl/intl.dart';
import 'package:serverpod/serverpod.dart';
import 'package:synclinkiotapp_server/src/generated/protocol.dart';

import 'dart:convert';
import 'package:crypto/crypto.dart';

class StateManager {
  // --- 指紋 (Fingerprint) 邏輯 ---
  /// 生成當前規則的參數指紋 (MD5)
  static String _generateFingerprint(AutomationRule rule) {
    final String raw;
    if (rule.schedule != null) {
      raw = 'sched-${rule.enabled}-${rule.schedule!.weekendOptions.map((e) => "${e.startTime}${e.stopTime}${e.duration}${e.interval}${e.frequency}").join()}';
    } else if (rule.timer != null) {
      raw = 'timer-${rule.enabled}-${rule.timer!.startTime}${rule.timer!.stopTime}${rule.timer!.duration}';
    } else if (rule.sensorTrigger != null) {
      raw = 'sensorTrigger-${rule.enabled}-${rule.sensorTrigger}';
    } else {
      raw = 'none';
    }
    return md5.convert(utf8.encode(raw)).toString();
  }

  /// 檢查指紋是否變更 (純檢查，不寫入)
  static Future<bool> isParameterChanged(Session session, AutomationRule rule, String type) async {
    final currentFp = _generateFingerprint(rule);
    final savedFp = await session.caches.global.get<StringHolder>(CacheKeys.fp(rule.id!, type));
    // 如果沒有舊指紋，或者舊指紋與現在不同，代表有變動
    return savedFp == null || savedFp.value != currentFp;
  }

  /// 更新指紋快取 (確定發動後呼叫)
  static Future<void> updateFingerprint(Session session, AutomationRule rule, String type) async {
    final currentFp = _generateFingerprint(rule);
    await session.caches.global.put(
      CacheKeys.fp(rule.id!, type), 
      StringHolder(value: currentFp)
    );
  }

  /// 初始化規則狀態並啟動引擎鎖
  static Future<void> startEngine(Session session, AutomationRule rule, String type) async {
    // 1. 更新指紋 (蓋上最新參數印章)
    await updateFingerprint(session, rule, type);

    // 2. 設定運行鎖 (防止 Scanner 重複觸發)
    await session.caches.global.put(
      CacheKeys.lock(rule.id!, type), 
      StringHolder(value: RuleStatus.running)
    );
    // 3. 初始化內部循環狀態 (從 OFF 開始，確保進入 handle 後第一次切換成 ON)
    await session.caches.global.put(
      CacheKeys.state(rule.id!, type), 
      StringHolder(value: RuleStatus.off)
    );

    final initialState = (type == 'sensorTrigger') ? 'NONE' : RuleStatus.off;
    await session.caches.global.put(CacheKeys.state(rule.id!, type), StringHolder(value: initialState));
  }

  /// 清除該規則的所有相關快取
  static Future<void> clearAll(Session session, int ruleId, String type) async {
    await session.caches.global.invalidateKey(CacheKeys.lock(ruleId, type));
    await session.caches.global.invalidateKey(CacheKeys.state(ruleId, type));
    await session.caches.global.invalidateKey(CacheKeys.count(ruleId, type));
    await session.caches.global.invalidateKey(CacheKeys.fp(ruleId, type));
  }


  static Future<StringHolder?> checkExistLock(Session session, int id, String ruleType) async {
    final lockKey = CacheKeys.lock(id, ruleType);
    final existingLock = await session.caches.global.get<StringHolder>(lockKey);
    return existingLock;
  }


  static Future<void> setIDLE(Session session, String lockKey) async {
    await session.caches.global.put(lockKey, StringHolder(value: RuleStatus.idle));
  }

  static Future<void> setRunning(Session session, String lockKey) async {
    await session.caches.global.put(lockKey, StringHolder(value: RuleStatus.running));
  }

}
// ------------------------------------

class RuleStatus {
  static const String running = 'RUNNING'; // 引擎啟動中
  static const String idle = 'IDLE'; // 引擎休眠（非執行時段）
  static const String on = 'ON'; // 設備開啟
  static const String off = 'OFF'; // 設備關閉
}

// 快取 Key 常量
class CacheKeys {
  static String lock(int id, String type) =>
      'rule_lock_${type}_$id'; // 控制 Scanner 是否重複觸發
  static String state(int id, String type) =>
      'rule_state_${type}_$id'; // 控制 ON/OFF 循環切換
  static String count(int id, String type) =>
      'rule_count_${type}_$id'; // 🚩 新增：紀錄已執行次數
  static String fp(int id, String type) => 'rule:fp:$type:$id';
}


class TaskProgress {
  final bool isDone;
  final int currentCycle;
  final int totalElapsedSeconds;
  final bool checkDone;
  TaskProgress({
    required this.isDone,
    required this.currentCycle,
    required this.totalElapsedSeconds,
    required this.checkDone,
  });
}



// 檢查任務進度
TaskProgress checkTaskProgress(
  DateTime now,
  String start,
  String stop,
  int duration,
  int interval,
  int frequency,
) {
  final nowStr = DateFormat('HH:mm').format(now);

  // 1. 檢查時間是否已過結束點
  if (nowStr.compareTo(stop) > 0) {
    return TaskProgress(
      isDone: true,
      currentCycle: -1,
      totalElapsedSeconds: -1,
      checkDone: false,
    );
  }

  // 2. 解析時間並計算秒數差
  final DateFormat parser = DateFormat("HH:mm");
  final DateTime startTime = parser.parse(start);
  final DateTime currentTime = parser.parse(nowStr);
  int elapsedSeconds = currentTime.difference(startTime).inSeconds;

  if (elapsedSeconds < 0) {
    return TaskProgress(
      isDone: false,
      currentCycle: 0,
      totalElapsedSeconds: elapsedSeconds,
      checkDone: false,
    );
  }

  // 3. 計算循環
  int cycleSeconds = (duration + interval);
  if (cycleSeconds <= 0) cycleSeconds = 1; // 防呆

  // 計算當前是第幾次循環 (1-based)
  int currentCycle = (elapsedSeconds ~/ cycleSeconds) + 1;

  // 4. 判斷是否超過總次數
  bool isDone = (frequency > 0 && currentCycle > frequency);

  return TaskProgress(
    isDone: isDone,
    currentCycle: currentCycle,
    totalElapsedSeconds: elapsedSeconds,
    checkDone: false,
  );
}




Weekend getTodayEnum(DateTime now) {
  // 這樣寫最保險，不論 Enum 怎麼排，只要這裡對了就全對
  return Weekend.values[now.weekday % 7];
}



// 超過時間返回false，在時間內返回true
bool isSimpleTimeInRange(DateTime now, String? start, String? stop) {
  if (start == null || stop == null || start.isEmpty || stop.isEmpty) return false;
  final nowStr = DateFormat('HH:mm').format(now);
  return nowStr.compareTo(start) >= 0 && nowStr.compareTo(stop) <= 0;
}





String? getRuleTypeByCall(AutomationRule rule) {
  if(rule.id == null) return null;
  if(rule.schedule != null) {
    return 'schedule';
  } else if(rule.timer != null) {
    return 'timer';
  } else if(rule.sensorTrigger != null) {
    return 'sensorTrigger';
  } else {
    return null;
  }
}




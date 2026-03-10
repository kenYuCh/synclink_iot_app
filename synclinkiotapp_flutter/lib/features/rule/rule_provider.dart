import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/features/device/device_provider.dart';
import 'package:synclinkiotapp_flutter/features/device/device_service.dart';
import 'package:synclinkiotapp_flutter/main.dart';

/// 從 server RuleEndpoint 取得當前使用者規則
final ruleListProvider =
    FutureProvider.autoDispose<List<AutomationRule>>((ref) async {
  return client.rule.getMyRules();
});

/// 依 RuleType 過濾規則
final filteredRulesProvider =
    Provider.family<AsyncValue<List<AutomationRule>>, RuleType>((ref, type) {
  final asyncRules = ref.watch(ruleListProvider);
  print('******** filteredRulesProvider: ${asyncRules.value?.toJson()}');
  return asyncRules.whenData(
      (list) => list.where((rule) => rule.tag == type).toList());
});


final thresholdRoleOptionsProvider =
    FutureProvider<List<ThresholdOperatorOption>>((ref) async {
  // 這裡換成你的資料庫查詢語句，例如：return await db.getLanguages();
  // await Future.delayed(const Duration(seconds: 1)); // 模擬網路/資料庫延遲
  return [
    ThresholdOperatorOption(op: ThresholdOperator.greaterThan, label: '大於'),
    ThresholdOperatorOption(op: ThresholdOperator.greaterThanOrEqual, label: '大於等於'),
    ThresholdOperatorOption(op: ThresholdOperator.equal, label: '等於'),
    ThresholdOperatorOption(op: ThresholdOperator.lessThanOrEqual, label: '小於等於'),
    ThresholdOperatorOption(op: ThresholdOperator.lessThan, label: '小於'),
    ThresholdOperatorOption(op: ThresholdOperator.between, label: '介於'),
    ThresholdOperatorOption(op: ThresholdOperator.outside, label: '不在範圍內')
  ];
});




final scheduleTimerOptionsProvider =
    FutureProvider<List<ScheduleTimer>>((ref) async {
  // 這裡換成你的資料庫查詢語句，例如：return await db.getLanguages();
  // await Future.delayed(const Duration(seconds: 1)); // 模擬網路/資料庫延遲
  return [
    ScheduleTimer(weekend: WeekendOperatorOption(op: Weekend.Sunday, label: '星期日'), startTime: '00:00', stopTime: '00:00', duration: 0, interval: 0, enabled: false),
    ScheduleTimer(weekend: WeekendOperatorOption(op: Weekend.Monday, label: '星期一'), startTime: '00:00', stopTime: '00:00', duration: 0, interval: 0, enabled: false),
    ScheduleTimer(weekend: WeekendOperatorOption(op: Weekend.Tuesday, label: '星期二'), startTime: '00:00', stopTime: '00:00', duration: 0, interval: 0, enabled: false),
    ScheduleTimer(weekend: WeekendOperatorOption(op: Weekend.Wednesday, label: '星期三'), startTime: '00:00', stopTime: '00:00', duration: 0, interval: 0, enabled: false),
    ScheduleTimer(weekend: WeekendOperatorOption(op: Weekend.Thursday, label: '星期四'), startTime: '00:00', stopTime: '00:00', duration: 0, interval: 0, enabled: false),
    ScheduleTimer(weekend: WeekendOperatorOption(op: Weekend.Friday, label: '星期五'), startTime: '00:00', stopTime: '00:00', duration: 0, interval: 0, enabled: false),
    ScheduleTimer(weekend: WeekendOperatorOption(op: Weekend.Saturday, label: '星期六'), startTime: '00:00', stopTime: '00:00', duration: 0, interval: 0, enabled: false),
  ];
});

final weekDayOptionsProvider =
    FutureProvider<List<WeekendOperatorOption>>((ref) async {
  // 這裡換成你的資料庫查詢語句，例如：return await db.getLanguages();
  // await Future.delayed(const Duration(seconds: 1)); // 模擬網路/資料庫延遲
  return [
    WeekendOperatorOption(op: Weekend.Sunday, label: '星期日'),
    WeekendOperatorOption(op: Weekend.Monday, label: '星期一'),
    WeekendOperatorOption(op: Weekend.Tuesday, label: '星期二'),
    WeekendOperatorOption(op: Weekend.Wednesday, label: '星期三'),
    WeekendOperatorOption(op: Weekend.Thursday, label: '星期四'),
    WeekendOperatorOption(op: Weekend.Friday, label: '星期五'),
    WeekendOperatorOption(op: Weekend.Saturday, label: '星期六'),
    WeekendOperatorOption(op: Weekend.EveryDay, label: '每天'),
  ];
});



// For Rule Page.
final appPointWithTelemetry = FutureProvider((ref) async {
  try {
    return await DeviceService(ref).getMyServicePointsWithTelemetry();
  } catch (_) {
    return [];
  }
});

/// 依 DeviceFeatureType 取得可選的 Sensor/Actuator 選項
/// 優先使用 ActiveServicePoint（有付費點數），若為空則 fallback 至 Device.features
final filteredDeviceOptionsProvider =
    Provider.family<AsyncValue<List<SensorTriggerOption>>, DeviceFeatureType>((ref, featureType) {
  final pointsAsync = ref.watch(appPointWithTelemetry);
  final devicesAsync = ref.watch(appDevicesProvider);
  return pointsAsync.whenData((points) {
    final result = <SensorTriggerOption>[];
    final seen = <String>{};
    for (final point in points) {
      final device = point.device;
      final feature = point.feature;
      if (device == null || feature == null) continue;
      if (feature.featureType != featureType) continue;
      final key = '${device.sn}_${feature.name}';
      if (seen.contains(key)) continue;
      seen.add(key);
      result.add(SensorTriggerOption(
        serial: device.sn,
        displayName: device.displayName ?? device.sn,
        featureLabel: feature.label ?? feature.name,
        featureName: feature.name,
        featureType: feature.featureType,
      ));
    }
    if (result.isNotEmpty) return result;
    // Fallback: 使用 Device.features（Device.features 可能為空）
    final devices = devicesAsync;
    if (devicesAsync.isEmpty) return result;
    return devices.expand((device) {
      return device.features
          .where((f) => f != null && f.featureType == featureType)
          .map((f) => SensorTriggerOption(
                serial: device.sn,
                displayName: device.displayName ?? device.sn,
                featureLabel: f!.label ?? f.name,
                featureName: f.name,
                featureType: f.featureType,
              ));
    }).toList();
  });
});


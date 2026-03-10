// 2. 修改 Provider 進行轉換
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/common/models/time_range.dart';
import 'package:synclinkiotapp_flutter/main.dart';


// 1. 資料儲存槽 (存數據)
class AppDevicesNotifier extends StateNotifier<List<Device>> {
  AppDevicesNotifier() : super([]);

  void setList(List<Device> list) => state = list;
  void addItem(Device item) => state = [...state, item];
  void removeItem(int id) {
    state = state.where((d) => d.id != id).toList();
  }
  void updateItem(Device item) {
    state = [
      for (final d in state)
        if (d.id == item.id) item else d
    ];
  }
  Device? getItem(int deviceId) {
    return state.firstWhere((d) => d.id == deviceId);
  }


}

// 2. Dashboard 過濾狀態
final appDevicesProvider = StateNotifierProvider<AppDevicesNotifier, List<Device>>((ref) {
  return AppDevicesNotifier();
});



// Dashboard Classification
final dashboardFilterTagProvider = StateProvider<String>((ref) => "all"); // all, 1, 2 ...


final filteredDevicesProvider = Provider<List<Device>>((ref) {
  final allDevices = ref.watch(appDevicesProvider); // 假設這是你的原始設備清單
  final filterTag = ref.watch(dashboardFilterTagProvider);

  if (filterTag == 'all') return allDevices;

  return allDevices.where((device) {
    if (filterTag.startsWith('g_')) {
      // 案場過濾：比對 groupId
      final gid = int.tryParse(filterTag.replaceFirst('g_', ''));
      return device.groupId == gid;
    } else if (filterTag.startsWith('a_')) {
      // 區域過濾：比對 areaId
      final aid = int.tryParse(filterTag.replaceFirst('a_', ''));
      return device.areaId == aid;
    }
    return false;
  }).toList();
});













// 假設這是你的控制邏輯
final deviceControlProvider = Provider((ref) => DeviceControlService());
final featureLoadingProvider = StateProvider<Set<String>>((ref) => {});
class DeviceControlService {
  Future<void> toggleActuator(Device device, DeviceFeatureName featureName, String value) async {
    await client.deviceControl.sendDeviceOp(
      sn: device.sn, 
      target: featureName.name, 
      payloadJson: value
    );
    print("發送指令: ${device.displayName} - ${featureName.name} 設為 $value");
  }
}











// ------------------ Device Page --------------

// 管理當前選擇的時間範圍
final selectedRangeProvider = StateProvider<TimeRange>((ref) => TimeRange.hour1);
// 管理自選時段的 DateTimeRange
final customDateRangeProvider = StateProvider.autoDispose<DateTimeRange?>((ref) => null);

final metricDataProvider = FutureProvider.family.autoDispose<List<DataFeature>?, MetricParams>((ref, params) async {
  // 這裡只負責抓資料，不處理時間計算邏輯
  final re = await client.data.getDataRange(
    params.sn, 
    params.startStr, 
    params.endStr
  );
  return re;
});
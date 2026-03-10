import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/features/device/device_provider.dart';
import 'package:synclinkiotapp_flutter/main.dart';

// API + Ref
class DeviceService {
  final Ref ref;
  DeviceService(this.ref);

  // 取得數據並填入儲存槽
  Future<List<Device>?> refresh() async {
    final devices = await client.device.getMyDevices();
    if (devices != null) {
      // 🎯 更新 Provider，這會觸發所有監聽 filteredDashboardDevicesProvider 的 UI 刷新
      ref.read(appDevicesProvider.notifier).setList(devices);
    }
    return devices;
  }

  Future<Device?> create(Device device) async {
    final res = await client.device.create(device);
    if(res != null) {
      // 🎯 一條龍：成功就直接塞進清單
      ref.read(appDevicesProvider.notifier).addItem(res);
    }
    return res;
  }
  
  Future<Device?> update(Device device) async {
    final updated = await client.device.update(device);
    if (updated != null) {
      // 🎯 一條龍：成功就直接更新該筆資料
      ref.read(appDevicesProvider.notifier).updateItem(updated);
    }
    return updated;
  }

  Future<bool> delete(int id) async {
    try {
      await client.device.delete(id);
      // 🎯 一條龍：成功就從清單移除
      ref.read(appDevicesProvider.notifier).removeItem(id);
      return true;
    } catch (_) {
      return false;
    }
  }

  // 純數據獲取，不影響本地設備狀態
  Future<List<ActiveServicePoint>> getMyServicePointsWithTelemetry() async {
    return await client.device.getMyServicePointsWithTelemetry();
  }


  Future<void> setGroup(Device device, int? groupId, int? areaId) async {
    device.groupId = groupId;
    device.areaId = areaId;
    await client.device.update(device);
    await refresh();
  }

}

// 2. 業務邏輯入口
final deviceServiceProvider = Provider((ref) => DeviceService(ref));































// // 🚩 提供 Repository 的 Provider
// final deviceServiceProvider = Provider((ref) {
//   final service = DeviceRepository(client); // 假設 client 是全域或另一個 Provider
//   return DeviceService(service);
// });




// // 3. 整合過濾 Provider
// final filteredDeviceListProvider = Provider<List<Device>>((ref) {
//   final filterGroup = ref.watch(deviceFilterGroupProvider); // 例如 "all" 或 "group_1"

//   Iterable<Device> temp = allDevices;

//   // --- 1. 處理 分類/區域 過濾 ---
//   if (filterGroup != "all") {
//     final parts = filterGroup.split('_');
//     if (parts.length == 2) {
//       final type = parts[0]; // "group" 或 "area"
//       final targetId = int.tryParse(parts[1]);

//       temp = temp.where((d) {
//         if (type == 'group') {
//           return d.group == targetId;
//         } else if (type == 'area') {
//           return d.area == targetId;
//         }
//         return true;
//       });
//     }
//   }
//   return temp.toList();
// });


// // /// 過濾後的設備列表（依案場/區域篩選）
// final filteredDashboardDevicesProvider =
//     Provider<AsyncValue<List<Device>>>((ref) {
//   final devicesAsync = ref.watch(appDevicesProvider);
//   final filterId = ref.watch(deviceFilterGroupProvider);

//   return devicesAsync.whenData((devices) {
//     if (devices == null) return [];
//     if (filterId == 'all') return devices;
//     if (filterId.startsWith('g_')) {
//       final groupId = int.tryParse(filterId.substring(2));
//       if (groupId == null) return devices;
//       return devices.where((d) => d.group == groupId).toList();
//     }
//     if (filterId.startsWith('a_')) {
//       final areaId = int.tryParse(filterId.substring(2));
//       if (areaId == null) return devices;
//       return devices.where((d) => d.area == areaId).toList();
//     }
//     return devices;
//   });
// });




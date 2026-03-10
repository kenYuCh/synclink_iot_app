import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';

class AppGroupsNotifier extends StateNotifier<List<Group>> {
  AppGroupsNotifier() : super([]);

  // --- 基本 CRUD ---
  
  void setGroups(List<Group> groups) => state = groups;

  void addGroup(Group group) => state = [...state, group];

  void updateGroup(Group group) {
    // 修正：原本邏輯中誤用了變數 a，應改為 g
    state = [for (final g in state) if (g.id == group.id) group else g];
  }

  void removeGroup(int groupId) {
    state = state.where((g) => g.id != groupId).toList();
  }

  // --- 進階關聯操作 ---

  /// 更新特定案場中的資料，並保持其內部的 areas 不變
  /// 如果你是從 Server 拿到新的 Group 資料且包含 Areas，直接用 updateGroup 即可
  void updateGroupDetails(Group group) {
    state = [
      for (final g in state)
        if (g.id == group.id) 
          // 這裡確保如果你只想更新 Group 本身的欄位，而不覆蓋掉原本已讀取的 areas
          group.copyWith(areas: g.areas) 
        else g
    ];
  }

  /// 🎯 重點修復：獲取特定案場下的區域清單
  /// 因為 state 現在是 List<Group>，我們要先找到那個 Group，再取其 areas
  List<Area> getAreaByGroupId(UuidValue authUserId,int groupId) {
    // 找到對應的 Group
    final group = state.firstWhere(
      (g) => g.id == groupId,
      orElse: () => Group(id: -1, name: '', createdAt: DateTime.now(), updatedAt: DateTime.now(), authUserId: authUserId), // 避免崩潰
    );
    
    // 回傳該 Group 內部的 areas，若為 null 則回傳空陣列
    return group.areas ?? [];
  }

  /// 如果要在案場中新增一個區域 (本地端狀態同步)
  void addAreaToGroup(int groupId, Area newArea) {
    state = [
      for (final g in state)
        if (g.id == groupId)
          g.copyWith(areas: [...(g.areas ?? []), newArea])
        else
          g
    ];
  }
}

final appGroupsProvider = StateNotifierProvider<AppGroupsNotifier, List<Group>>((ref) {
  return AppGroupsNotifier();
});




/// 所有案場與其區域的扁平化資料（供篩選與名稱解析）
class GroupAreaFilterOption {
  //
  // final int deviceId;
  final int? groupId;
  final String groupLabel;
  final int? areaId;
  final String areaLabel;

  const GroupAreaFilterOption({
    // required this.deviceId,
    this.groupId,
    required this.groupLabel,
    this.areaId,
    required this.areaLabel,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GroupAreaFilterOption &&
          runtimeType == other.runtimeType &&
          groupId == other.groupId &&
          areaId == other.areaId;

  @override
  int get hashCode => groupId.hashCode ^ areaId.hashCode;
}




// final groupAreaOptionsProvider = Provider<List<Group>>((ref) {
//   final groups = ref.watch(appGroupsProvider);
//   final Map<int, List<Group>> tempMap = {};
//   for (var group in groups) {
//     tempMap.putIfAbsent(group.id!, () => []).add(group);
//   }
//   final List<Group> options = [];
//   // 2. 轉換為你的 GroupAreaFilterOption 模型
//   for (var entry in tempMap.entries) {
//     final groupId = entry.key;
//     final areas = entry.value;
//     // 取得 Group Label (從該組的第一個 Area 提取即可)
//     final groupName = areas.first.group?.name ?? "未知案場";
//     for (var area in areas) {
//       options.add(
//         Group(
//           groupId: groupId,
//           groupLabel: groupName,
//           areaId: area.id,
//           areaLabel: area.name,
//         ),
//       );
//     }
//   }
//   return options;
// });



import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:synclinkiotapp_client/synclinkiotapp_client.dart';
import 'package:synclinkiotapp_flutter/features/dashboard/group/group_provider.dart';
import 'package:synclinkiotapp_flutter/main.dart';

class GroupService {
  final Ref ref;
  GroupService(this.ref);

  // 取得數據並填入狀態
  Future<void> refresh() async {
    final groups = await client.group.getGroupsV2(); // 實際上拿到的是 List<Area>
    if (groups != null) {
      ref.read(appGroupsProvider.notifier).setGroups(groups);
    }
  }

  Future<List<Group>?> getGroups() async {
    final groups = await client.group.getGroupsV2(); // 實際上拿到的是 List<Area>
    if (groups != null) {
      ref.read(appGroupsProvider.notifier).setGroups(groups);
      return groups;
    }
    return null;

  }
  // ---------------- Group ----------------

  Future<Group?> updateGroup(Group group) async {
    final res = await client.group.updateGroup(group);
    if (res != null) {
      ref.read(appGroupsProvider.notifier).updateGroupDetails(res);
    }
    return res;
  }

  Future<bool> deleteGroup(int groupId) async {
    final success = await client.group.deleteGroup(groupId);
    if (success == true) {
      ref.read(appGroupsProvider.notifier).removeGroup(groupId);
    }
    return success ?? false;
  }

  Future<Group?> createGroup(Group newGroup) async {
    final group = await client.group.createGroup(newGroup);
    if(group != null) {
      ref.read(appGroupsProvider.notifier).addGroup(group);
      return group;
    }
    return null;
  }

  Future<Area?> createArea(Area newArea) async {
    final area = await client.group.createArea(newArea);
    if(area != null) {
      ref.read(appGroupsProvider.notifier).addAreaToGroup(area.groupId, area);
      return area;
    }
    return null;
  }

  // ---------------- Area ----------------

  // Future<Area?> createArea(Area area) async {
  //   final res = await client.group.createArea(area);
  //   if (res != null) {
  //     ref.read(appGroupsProvider.notifier).addAreaToGroup(res.groupId, res);
  //   }
  //   return res;
  // }

  // Future<Area?> updateArea(Area area) async {
  //   final res = await client.group.updateArea(area);
  //   if (res != null) {
  //     ref.read(appGroupsProvider.notifier).updateGroup(res);
  //   }
  //   return res;
  // }

  // Future<bool> deleteArea(Area area) async {
  //   final res = await client.group.deleteArea(area);
  //   if (res != null && area.id != null) {
  //     ref.read(appGroupsProvider.notifier).removeArea(area.id!);
  //     return true;
  //   }
  //   return false;
  // }
}


// 1. Service 層
final groupServiceProvider = Provider((ref) => GroupService(ref));














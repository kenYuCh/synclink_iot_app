import 'package:serverpod/serverpod.dart';
import 'package:synclinkiotapp_server/src/auth/authenticated_endpoint.dart';
import 'package:synclinkiotapp_server/src/helper/database_exception.dart';
import '../generated/protocol.dart';


// ignore: implementation_imports
class GroupEndpoint extends Endpoint {
  // 建立案場並自動成為 admin
  Future<Group?> createGroup(Session session, Group group) async {
    try {
      // 1. 取得當前使用者 UUID
      final authUserId = session.currentAuthUserId;
      if (authUserId == null) {
        session.log('createGroup error: authUserId is null', level: LogLevel.error);
        return null;
      }

      // // 使用 Transaction 確保資料完整性
      return await session.db.transaction((transaction) async {
        // 2. 檢查群組是否已存在
        var existingGroup = await Group.db.findFirstRow(
          session,
          where: (t) => t.name.equals(group.name),
          transaction: transaction,
        );
        // 已存在
        if(existingGroup != null) {
          session.log('createGroup: Group "${group.name}" already exists. Returning null.', level: LogLevel.info);
          return null;
        }
        // 
        var newGroup = Group(
          name: group.name,
          description: group.description,
          authUserId: authUserId,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
          // 插入群組
        final insertedGroup = await Group.db.insertRow(
          session,
          newGroup,
          transaction: transaction,
        );

          // 自動將建立者設為 Admin
        await GroupMember.db.insertRow(
          session,
          GroupMember(
            groupId: insertedGroup.id!,
            authUserId: authUserId,
            role: UserRole.admin.name,
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          ),
          transaction: transaction,
        );
        return insertedGroup;
      });
    } catch (e) {
      DbErrorHandler.handleUpdateError(e, session);
      rethrow;
    }
  }


  Future<Area?> createArea(Session session, Area area) async {
    return await Area.db.insertRow(session, area);
  }
  Future<Area?> updateArea(Session session, Area area) async {
    return await Area.db.updateRow(session, area);
  }
  Future<Area?> deleteArea(Session session, Area area) async {
    return await Area.db.deleteRow(session, area);
  }
  Future<bool?> deleteGroup(Session session, int groupId) async {
    try {
      // ResponseAPI(success: true, message: '刪除案場成功');
      final group = await Group.db.findById(session, groupId);
      if (group == null) return false; // not found group
      final deletedGroup = await Group.db.deleteRow(session, group);
      if (deletedGroup.id == null) return false; // delete failed
      return true;
    } catch (e) {
      DbErrorHandler.handleUpdateError(e, session);
      rethrow;
    }
  }
  Future<Group?> updateGroup(Session session,Group group) async {
    try {
      final r = await Group.db.updateRow(session, group);
      return r;
    } catch (e) {
      DbErrorHandler.handleUpdateError(e, session);
      rethrow;
    }
  }

  // Future<List<Area>?> getGroups(Session session) async {
  //   final authUserId = session.currentAuthUserId;
  //   if(authUserId == null) return null;

  //   // Group.db.find(session, include: Group.include());
 
  //   return await Area.db.find(session, 
  //     where: (t) => t.group.authUserId.equals(authUserId),
  //     include: Area.include(group: Group.include())
  //   );
    
  // }

  Future<List<Group>?> getGroupsV2(Session session) async {
    if(session.currentAuthUserId == null) return null;
    try {
      final res = await Group.db.find(
        session,
        where: (t) {
          return t.authUserId.equals(session.currentAuthUserId);
        },
        include: Group.include(areas: Area.includeList())
      );
      return res;
    } catch (e) {
      rethrow;
    }
  }

  //
  
}








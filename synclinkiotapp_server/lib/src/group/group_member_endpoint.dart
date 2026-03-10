import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:synclinkiotapp_server/src/auth/authenticated_endpoint.dart';
import 'package:synclinkiotapp_server/src/generated/protocol.dart';


// 案場分享

class GroupMemberEndpoint extends AuthenticatedEndpoint {
  // 1. 取得特定案場的所有成員名單
  Future<List<GroupMember>?> getMembersByGroup(
    Session session,
    int groupId,
  ) async {
    final authUserId = session.currentAuthUserId;

    // 安全檢查：只有該案場的成員才能看名單
    final me = await GroupMember.db.findFirstRow(
      session,
      where: (t) => t.groupId.equals(groupId) & t.authUserId.equals(authUserId),
    );
    if (me == null) return null;

    return await GroupMember.db.find(
      session,
      where: (t) => t.groupId.equals(groupId),
      // 💡 包含使用者資訊，這樣前端才能顯示 Email 或頭像
      include: GroupMember.include(
        authUser: AuthUser.include(),
      ),
      orderBy: (t) => t.createdAt,
    );
  }

  // 2. 修改成員角色 (例如：將成員設為 admin)
  Future<GroupMember?> updateMemberRole(
    Session session,
    int memberId,
    String newRole,
  ) async {
    final authUserId = session.currentAuthUserId;
    // 取得要被修改的成員紀錄
    final targetMember = await GroupMember.db.findById(session, memberId);
    if (targetMember == null) return null;

    // 安全檢查：只有案場的 admin 才能修改別人的角色
    final myRole = await GroupMember.db.findFirstRow(
      session,
      where: (t) =>
          t.groupId.equals(targetMember.groupId) &
          t.authUserId.equals(authUserId),
    );
    if (myRole?.role != UserRole.admin.name) {
      return null;
    }
    targetMember.role = newRole;
    return await GroupMember.db.updateRow(session, targetMember);
  }

  // 3. 移除成員 (踢出案場)
  Future<void> removeMember(Session session, int memberId) async {
    final authUserId = session.currentAuthUserId;
    final targetMember = await GroupMember.db.findById(session, memberId);
    if (targetMember == null) return;
    // 安全檢查：
    // 1. 管理員可以踢任何人
    // 2. 一般成員只能「退出」自己 (memberId 的 userId 等於當前 userId)
    final me = await GroupMember.db.findFirstRow(
      session,
      where: (t) =>
          t.groupId.equals(targetMember.groupId) &
          t.authUserId.equals(authUserId),
    );
    bool isSelf = targetMember.authUserId == authUserId;
    bool isAdmin = me?.role == UserRole.admin.name;
    if (!isSelf && !isAdmin) return;
    // 如果案場只剩一個人且又是 admin 要退出，可能需要額外邏輯（例如禁止退出或解散案場）
    await GroupMember.db.deleteRow(session, targetMember);
  }
}


/*
// 取得成員
var members = await client.groupMember.getMembersByGroup(groupId: 123);
// 踢人
await client.groupMember.removeMember(memberId: 456);

*/
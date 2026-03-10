import 'package:serverpod/serverpod.dart';
import 'package:synclinkiotapp_server/src/auth/authenticated_endpoint.dart';
import 'package:synclinkiotapp_server/src/generated/protocol.dart';

// 邀請他人共享設備 (只能指定某一台設備與之共享，不是共享帳號)
class InvitationEndpoint extends AuthenticatedEndpoint {
  // 1. 建立邀請碼 (僅限 Admin)
  Future<String?> createInvitation(
    Session session,
    int groupId,
    String role,
  ) async {
    final authUserId = session.currentAuthUserId;
    // 權限檢查：確認發起者是否為該案場的 Admin
    final me = await GroupMember.db.findFirstRow(
      session,
      where: (t) => t.groupId.equals(groupId) & t.authUserId.equals(authUserId),
    );
    
    if (me?.role != UserRole.admin.name) {
      return null;
    }

    // 產生唯一 Token (取 UUID 前 8 碼)
    final token = const Uuid().v4().substring(0, 8).toUpperCase();
    final invitation = Invitation(
      token: token,
      issuerId: authUserId!,
      groupId: groupId,
      role: role,
      expiresAt: DateTime.now().add(const Duration(hours: 24)), // 30天有效
      isUsed: false,
    );

    await Invitation.db.insertRow(session, invitation);
    return token;
  }

  // 2. 兌換邀請碼 (加入案場)
  Future<Group?> redeemInvitation(Session session, String token) async {
    final authUserId = session.currentAuthUserId;

    // 尋找有效 Token
    final invite = await Invitation.db.findFirstRow(
      session,
      where: (t) => t.token.equals(token) & t.isUsed.equals(false),
      include: Invitation.include(group: Group.include()),
    );

    // 檢查是否存在、過期或是否有 Group 資料
    if (invite == null || invite.group == null) {
      return null;
    }
    if (invite.expiresAt.isBefore(DateTime.now())) {
      return null;
    }

    // 檢查是否已經是成員，避免重複加入
    final existingMember = await GroupMember.db.findFirstRow(
      session,
      where: (t) =>
          t.groupId.equals(invite.groupId) & t.authUserId.equals(authUserId),
    );
    if (existingMember != null) {
      return null;
    }

    // 核心動作：加入成員表
    await GroupMember.db.insertRow(
      session,
      GroupMember(
        groupId: invite.groupId,
        authUserId: authUserId!,
        role: invite.role,
        createdAt: DateTime.now(),
      ),
    );

    // 標記 Token 已使用
    invite.isUsed = true;
    await Invitation.db.updateRow(session, invite);
    return invite.group!;
  }
}


/*
// 產生一個 8 碼 Token
String token = await client.invitation.createInvitation(groupId, 'member');

// 成功會回傳加入的 Group 物件
Group joinedGroup = await client.invitation.redeemInvitation(inviteCode);



*/
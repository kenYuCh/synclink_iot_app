import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart';
import 'package:synclinkiotapp_server/src/auth/authenticated_endpoint.dart';
import 'package:synclinkiotapp_server/src/generated/protocol.dart';
import 'package:synclinkiotapp_server/src/stream_room/room_stream_manager.dart';
import 'package:synclinkiotapp_server/src/stream_room/user_stream_manager.dart';

/// 串流房間：需密鑰加入、開設者可踢人、退出後無法收訊
class StreamRoomEndpoint extends AuthenticatedEndpoint {
  /// 開設房間，回傳房間與密鑰
  Future<StreamRoom?> create(Session session, String? name) async {
    final authUserId = session.currentAuthUserId;
    if (authUserId == null) throw Exception('需先登入');
    final key = _generateSecretKey();
    final room = await StreamRoom.db.insertRow(
      session,
      StreamRoom(
        name: name,
        secretKey: key,
        creatorId: authUserId,
      ),
    );
    await _addMember(session, room.id!, authUserId, 'active');
    return room;
  }

  /// 攜帶密鑰加入房間
  Future<bool> join(Session session, int roomId, String secretKey) async {
    final authUserId = session.currentAuthUserId;
    if (authUserId == null) throw Exception('需先登入');
    final room = await StreamRoom.db.findById(session, roomId);
    if (room == null) throw Exception('房間不存在');
    if (room.secretKey != secretKey) throw Exception('密鑰錯誤');
    final existing = await StreamRoomMember.db.findFirstRow(
      session,
      where: (t) =>
          t.roomId.equals(roomId) & t.memberId.equals(authUserId),
    );
    if (existing != null) {
      if (existing.status == 'kicked') throw Exception('你已被踢除，無法重新加入');
      if (existing.status == 'active') return true;
      existing.status = 'active';
      await StreamRoomMember.db.updateRow(session, existing);
      return true;
    }
    await _addMember(session, roomId, authUserId, 'active');
    return true;
  }

  /// 退出房間
  Future<bool> leave(Session session, int roomId) async {
    final authUserId = session.currentAuthUserId;
    if (authUserId == null) throw Exception('需先登入');
    final member = await StreamRoomMember.db.findFirstRow(
      session,
      where: (t) =>
          t.roomId.equals(roomId) & t.memberId.equals(authUserId),
    );
    if (member == null) return false;
    member.status = 'left';
    await StreamRoomMember.db.updateRow(session, member);
    return true;
  }

  /// 開設者踢除成員
  Future<bool> kickMember(Session session, int roomId, String targetMemberId) async {
    final authUserId = session.currentAuthUserId;
    if (authUserId == null) throw Exception('需先登入');
    final room = await StreamRoom.db.findById(session, roomId);
    if (room == null || room.creatorId != authUserId) {
      throw Exception('僅開設者可踢人');
    }
    final targetUuid = UuidValue.fromString(targetMemberId);
    final member = await StreamRoomMember.db.findFirstRow(
      session,
      where: (t) =>
          t.roomId.equals(roomId) & t.memberId.equals(targetUuid),
    );
    if (member == null) return false;
    member.status = 'kicked';
    await StreamRoomMember.db.updateRow(session, member);
    return true;
  }

  /// 發送訊息（需為房內成員，可附加圖片 fileId）
  Future<StreamRoomMessage?> sendMessage(
    Session session,
    int roomId,
    String content, {
    int? fileId,
  }) async {
    final authUserId = session.currentAuthUserId;
    if (authUserId == null) throw Exception('需先登入');
    if (!await _isActiveMember(session, roomId, authUserId)) {
      throw Exception('非房內成員無法發送');
    }
    if(fileId==null) return null;
    final msg = await StreamRoomMessage.db.insertRow(
      session,
      StreamRoomMessage(
        roomId: roomId,
        senderId: authUserId,
        content: content,
        fileId: fileId,
      ),
    );
    final full = await StreamRoomMessage.db.findById(
      session,
      msg.id!,
      include: StreamRoomMessage.include(
        sender: AuthUser.include(),
        file: StoredFile.include(),
      ),
    );
    if (full != null) broadcastToRoom(roomId, full);
    return full ?? msg;
  }

  /// 即時串流：僅房內 active 成員可訂閱
  Stream<StreamRoomMessage> watchRoomMessages(Session session, int roomId) async* {
    final authUserId = session.currentAuthUserId;
    if (authUserId == null) throw Exception('需先登入');
    if (!await _isActiveMember(session, roomId, authUserId)) {
      throw Exception('非房內成員無法訂閱');
    }
    final recent = await StreamRoomMessage.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.createdAt,
      orderDescending: true,
      limit: 50,
      include: StreamRoomMessage.include(
        sender: AuthUser.include(),
        file: StoredFile.include(),
      ),
    );
    for (var i = recent.length - 1; i >= 0; i--) {
      yield recent[i];
    }
    await for (final msg in roomMessageStream(roomId)) {
      yield msg;
    }
  }

  Future<void> _addMember(
      Session session, int roomId, UuidValue authUserId, String status) async {
    await StreamRoomMember.db.insertRow(
      session,
      StreamRoomMember(
        roomId: roomId,
        memberId: authUserId,
        status: status,
      ),
    );
  }

  Future<bool> _isActiveMember(
      Session session, int roomId, UuidValue authUserId) async {
    final m = await StreamRoomMember.db.findFirstRow(
      session,
      where: (t) =>
          t.roomId.equals(roomId) &
          t.memberId.equals(authUserId) &
          t.status.equals('active'),
    );
    return m != null;
  }

  /// 使用者串流：登入後訂閱，接收即時 telemetry + 每 20 秒 heartbeat
  Stream<UserStreamEvent> watchMyStream(Session session) async* {
    final authUserId = session.currentAuthUserId;
    if (authUserId == null) throw Exception('需先登入');
    await for (final event in userStreamWithHeartbeat(authUserId)) {
      yield event;
    }
  }

  /// 房間歷史紀錄（分頁）
  Future<List<StreamRoomMessage>> getRoomHistory(
    Session session,
    int roomId, {
    int limit = 50,
    int offset = 0,
  }) async {
    final authUserId = session.currentAuthUserId;
    if (authUserId == null) throw Exception('需先登入');
    if (!await _isActiveMember(session, roomId, authUserId)) {
      throw Exception('非房內成員無法查看歷史');
    }
    return await StreamRoomMessage.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.createdAt,
      orderDescending: true,
      limit: limit,
      offset: offset,
      include: StreamRoomMessage.include(
        sender: AuthUser.include(),
        file: StoredFile.include(),
      ),
    );
  }

  String _generateSecretKey() {
    final now = DateTime.now().millisecondsSinceEpoch;
    return 'rm_${now}_${now % 10000}';
  }
}

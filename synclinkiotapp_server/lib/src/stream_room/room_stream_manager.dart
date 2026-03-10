// 房間訊息廣播：每個房間一個 broadcast stream
import 'dart:async';
import 'package:synclinkiotapp_server/src/generated/protocol.dart';

final _roomStreams = <int, StreamController<StreamRoomMessage>>{};

StreamController<StreamRoomMessage> _getOrCreateStream(int roomId) {
  return _roomStreams.putIfAbsent(
    roomId,
    () => StreamController<StreamRoomMessage>.broadcast(),
  );
}

/// 廣播訊息至房間內所有訂閱者
void broadcastToRoom(int roomId, StreamRoomMessage msg) {
  final ctrl = _roomStreams[roomId];
  if (ctrl != null && !ctrl.isClosed) {
    ctrl.add(msg);
  }
}

/// 取得房間串流（供 watchRoomMessages 訂閱）
Stream<StreamRoomMessage> roomMessageStream(int roomId) {
  return _getOrCreateStream(roomId).stream;
}

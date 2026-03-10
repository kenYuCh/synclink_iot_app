// 使用者串流：依 authUserId 綁定，MQTT 訊息依設備擁有者路由
import 'dart:async';
import 'dart:convert';
import 'package:serverpod/serverpod.dart';
import 'package:synclinkiotapp_server/src/generated/protocol.dart';

final _userStreams = <String, StreamController<UserStreamEvent>>{};

StreamController<UserStreamEvent> _getOrCreateStream(UuidValue userId) {
  final key = userId.toString();
  return _userStreams.putIfAbsent(
    key,
    () => StreamController<UserStreamEvent>.broadcast(),
  );
}

/// 依 authUserId 推送 telemetry 至對應使用者的 stream
/// 由 MQTT Bridge 呼叫，Device.authUserId 決定發送到哪個 stream
void broadcastTelemetryToUser(UuidValue authUserId, String sn, Map<String, dynamic> payload) {
  final ctrl = _getOrCreateStream(authUserId);
  if (!ctrl.isClosed) {
    final payloadStr = jsonEncode(
      payload.map((k, v) => MapEntry(k, v?.toString())),
    );
    ctrl.add(UserStreamEvent(
      type: 'telemetry',
      sn: sn,
      payloadJson: payloadStr,
      ts: DateTime.now().toIso8601String(),
    ));
  }
}

/// 依 authUserId 推送自訂事件至 stream（供其他 MQTT topic 使用）
void broadcastToUserStream(UuidValue authUserId, UserStreamEvent event) {
  final ctrl = _getOrCreateStream(authUserId);
  if (!ctrl.isClosed) ctrl.add(event);
}

/// 取得使用者串流
Stream<UserStreamEvent> userStream(UuidValue userId) {
  return _getOrCreateStream(userId).stream;
}

/// 合併 heartbeat（每 20 秒 ping）維持連線，避免 WebSocket 閒置關閉
Stream<UserStreamEvent> userStreamWithHeartbeat(UuidValue userId) async* {
  final main = userStream(userId);
  const interval = Duration(seconds: 20);
  final heartbeat = Stream.periodic(
    interval,
    (_) => UserStreamEvent(
      type: 'ping',
      sn: null,
      payloadJson: null,
      ts: DateTime.now().toIso8601String(),
    ),
  );
  final ctrl = StreamController<UserStreamEvent>();
  final mainSub = main.listen(ctrl.add, onError: ctrl.addError);
  final heartbeatSub = heartbeat.listen((e) {
    if (!ctrl.isClosed) ctrl.add(e);
  });
  ctrl.onCancel = () {
    mainSub.cancel();
    heartbeatSub.cancel();
  };
  yield* ctrl.stream;
}

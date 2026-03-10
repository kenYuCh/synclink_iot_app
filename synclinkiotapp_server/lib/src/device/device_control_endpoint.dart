import 'dart:convert';
import 'package:serverpod/serverpod.dart';
import 'package:synclinkiotapp_server/src/auth/authenticated_endpoint.dart';
import 'package:synclinkiotapp_server/src/generated/protocol.dart';
import 'package:synclinkiotapp_server/src/mqtts/mqtts_telemetry_bridge.dart';

class DeviceControlEndpoint extends AuthenticatedEndpoint {
  Future<String> getDeviceControl(Session session) async {
    return 'deviceControl';
  }

  /// Client 發送控制參數，Server 轉發至 MQTT devices/{authUserId}/op
  /// body: { "type":"op", "sn":"xxx", "target":"relay1", "payload":{...}, "ts":"..." }
  Future<void> sendDeviceOp(
    Session session, {
    required String sn,
    required String target,
    required String payloadJson,
  }) async {
    final authUserId = session.currentAuthUserId;
    if (authUserId == null) throw Exception('需先登入');

    final device = await Device.db.findFirstRow(
      session,
      where: (t) => t.sn.equals(sn) & t.authUserId.equals(authUserId),
    );
    if (device == null) throw Exception('設備不存在或無權限');

    final payloadMap = jsonDecode(payloadJson) as Map<String, dynamic>? ?? {};
    final body = {
      'type': 'op',
      'sn': sn,
      'target': target,
      'payload': payloadMap,
      'ts': DateTime.now().toIso8601String(),
    };
    final message = jsonEncode(body);
    TelemetryIngestBridge.instance?.publishOp(authUserId, message);
  }
} 
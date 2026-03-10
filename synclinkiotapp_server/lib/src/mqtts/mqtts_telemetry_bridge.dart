// Bridge：MQTT telemetry → DB + 依 authUserId 推送到 Stream Room
// Telemetry: devices/{authUserId}/telemetry，格式 type/sn/target/payload/ts，payload 僅含測量參數
import 'dart:async';
import 'dart:convert';
import 'package:mqtt_client/mqtt_client.dart';
import 'package:serverpod/serverpod.dart';
import 'package:synclinkiotapp_server/src/generated/protocol.dart';
import 'package:synclinkiotapp_server/src/helper/timescaledb_repo.dart';
import 'package:synclinkiotapp_server/src/iot/telemetry_update_stream.dart';
import 'package:synclinkiotapp_server/src/stream_room/user_stream_manager.dart';
import 'package:synclinkiotapp_server/src/mqtts/mqtts_connect.dart';

/// MQTT telemetry：Topic 為 devices/{authUserId}/telemetry
/// OP 命令：Server 轉發 Client 請求至 devices/{authUserId}/op
class TelemetryIngestBridge extends MqttsConnectionServiceTest {
  TelemetryIngestBridge(Serverpod serverpod) {
    _instance = this;
  }

  static TelemetryIngestBridge? _instance;
  static TelemetryIngestBridge? get instance => _instance;

  /// 轉發 OP 命令至 MQTT devices/{authUserId}/op
  void publishOp(UuidValue authUserId, String message) {
    final topic = 'devices/${authUserId.toString()}/op';
    publishMessage(topic, message, MqttQos.atLeastOnce);
  }
  // TODO: 寫入 TimescaleDB
  @override
  void onUpdates(List<MqttReceivedMessage<MqttMessage?>> messages) {
    super.onUpdates(messages);
    for (final m in messages) {
      try {
        final topicAuthUserId = _authUserIdFromTopic(m.topic);
        if (topicAuthUserId == null) continue;

        final payloadMsg = m.payload as MqttPublishMessage;
        final pt = MqttPublishPayload.bytesToStringAsString(
            payloadMsg.payload.message);
        final parsed = _parseTelemetry(pt);
        if (parsed == null) continue;

        unawaited(_persistAndBroadcast(
          topicAuthUserId,
          parsed.sn,
          parsed.payload,
        ).catchError((e, st) =>
            print('TelemetryIngest 非同步錯誤: $e\n$st')));
      } catch (e, st) {
        print('TelemetryIngest onUpdates 錯誤: $e\n$st');
      }
    }
  }

  /// 從 Topic devices/{authUserId}/telemetry 取得 authUserId
  UuidValue? _authUserIdFromTopic(String topic) {
    final parts = topic.split('/');
    if (parts.length < 3 || parts[0] != 'devices' || parts[2] != 'telemetry') {
      return null;
    }
    try {
      return UuidValue.fromString(parts[1]);
    } catch (_) {
      return null;
    }
  }
  // MQTT 接收資料
  /// 感測器接收格式：type/sn/target/payload/ts，payload 僅含測量參數
  /// { "type":"telemetry", "sn":"xxx", "target":"", "payload":{ "temp":10, "humidity":60 }, "ts":"..." }
  ({String sn, Map<String, dynamic> payload})? _parseTelemetry(String json) {
    try {
      final map = jsonDecode(json) as Map<String, dynamic>?;
      if (map == null) return null;

      final type = map['type'] as String? ?? '';
      const allowedTypes = {'telemetry', 'verify'};
      if (!allowedTypes.contains(type)) return null;
      

      final sn = map['sn'] as String? ?? '';
      if (sn.isEmpty) return null;

      final p = map['payload'];
      final payloadMap = p is Map<String, dynamic>
          ? p
          : p is Map
              ? Map<String, dynamic>.from(p)
              : <String, dynamic>{};

      return (sn: sn, payload: payloadMap);
    } catch (_) {
      return null;
    }
  }

  // 
  Future<void> _persistAndBroadcast(
      UuidValue authUserId, String sn, Map<String, dynamic> payload) async {
    if (sn.isEmpty) return;
    final session = await Serverpod.instance.createSession();
    try {
      final device = await Device.db.findFirstRow(
        session,
        where: (t) => t.sn.equals(sn),
      );
      if (device == null) {
        return; // 未註冊設備略過
      }
      if (device.authUserId != authUserId) {
        return; // Topic authUserId 與設備擁有者不符，略過
      }
      // 已註冊且擁有者吻合，寫入 DB 並推送到 stream
      var activePoints = await ActiveServicePoint.db.find(
        session,
        where: (t) => t.deviceId.equals(device.id!) & t.isPaid.equals(true),
        include: ActiveServicePoint.include(feature: DeviceFeatureName.include()),
      );
      // 若無 ActiveServicePoint，依 payload key 自動建立（適用測試設備）
      if (activePoints.isEmpty && payload.isNotEmpty) {
        for (final key in payload.keys) {
          if (key.isEmpty) continue;
          final feature = await DeviceFeatureName.db.findFirstRow(
            session,
            where: (t) => t.name.equals(key),
          );
          if (feature != null) {
            await ActiveServicePoint.db.insertRow(
              session,
              ActiveServicePoint(
                deviceId: device.id!,
                featureId: feature.id!,
                isPaid: true,
                monthlyPrice: 5.0,
                updatedAt: DateTime.now(),
              ),
            );
          }
        }
        // ...
        activePoints = await ActiveServicePoint.db.find(
          session,
          where: (t) => t.deviceId.equals(device.id!) & t.isPaid.equals(true),
          include: ActiveServicePoint.include(feature: DeviceFeatureName.include()),
        );
      }
      final repo = IotDataRepository(timedbPool);
      await session.db.transaction((tx) async {
        // 1. 準備一個 Map 來收集這次上傳的所有數值
        final Map<String, String> featureMap = {};
        final now = DateTime.now();
        
        for (final point in activePoints) {
          final key = point.feature?.name ?? '';
          if (key.isEmpty || !payload.containsKey(key)) continue;
          final valueStr = payload[key].toString();
          // ... 
          // 更新即時狀態 (維持原本 Postgres 的 ActiveServicePoint)
          point.lastValue = valueStr;
          point.updatedAt = now;
          // 更新 Postgres DB
          await ActiveServicePoint.db.updateRow(session, point, transaction: tx);
          // 收集要寫入時序資料庫的數據
          featureMap[key] = valueStr;
        }

        // 2. 如果有收集到數據，一次性寫入 TimescaleDB (DataFeature)
        if (featureMap.isNotEmpty) {
          // 轉換為你的 FeatureValue 物件清單
          final List<FeatureValue> featureValues = featureMap.entries.map((e) {
            return FeatureValue(
              name: e.key,
              value: e.value,
            );
          }).toList();

          // 呼叫你剛才寫好的 Repository insert 方法
          // 這裡建議將 repo 的 pool 指向 session 的連接或是共用的 pool
          // TODO: 寫入 TimescaleDB
          await repo.insert(
            DataFeature(
              time: now,
              deviceId: device.sn, // 確保這裏是 String
              featureValue: featureValues,
            ),
          );
        }
      });
      // TODO: 更新 device 的 lastSeenAt
      await Device.db.updateRow(
        session,
        device.copyWith(lastSeenAt: DateTime.now()),
      );
      notifyTelemetryUpdated(); // ...
      broadcastTelemetryToUser(authUserId, sn, payload); // ...
    } catch (e) {
      session.log('TelemetryIngest 錯誤 ($sn): $e', level: LogLevel.error);
    } finally {
      await session.close();
    }
  }
}

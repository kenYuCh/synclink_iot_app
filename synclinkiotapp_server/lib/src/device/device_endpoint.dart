import 'package:serverpod/serverpod.dart';
import 'package:synclinkiotapp_server/src/auth/authenticated_endpoint.dart';
import 'package:synclinkiotapp_server/src/device/device_provision_service.dart';
import 'package:synclinkiotapp_server/src/generated/protocol.dart';
import 'package:synclinkiotapp_server/src/helper/database_exception.dart';
import 'package:synclinkiotapp_server/src/iot/telemetry_update_stream.dart';

class DeviceEndpoint extends AuthenticatedEndpoint {
 
  Future<Device?> create(Session session, Device device) async {
    try {
      final authUserId = session.currentAuthUserId;
      device.authUserId = authUserId!;
      return await Device.db.insertRow(session, device);
    } catch (e) {
      DbErrorHandler.handleUpdateError(e, session);
      rethrow;
    }
  }

  Future<Device?> update(Session session, Device device) async {
    try {
      final authUserId = session.currentAuthUserId;
      device.authUserId = authUserId!;
      return await Device.db.updateRow(session, device);
    } catch (e) {
      DbErrorHandler.handleUpdateError(e, session);
      rethrow;
    }
  }

  Future<Device?> delete(Session session, int deviceId) async {
    try {
      final authUserId = session.currentAuthUserId;
      final device = await Device.db.findById(session, deviceId);
      if (device == null) return null;
      if (authUserId != null && device.authUserId != authUserId) {
        throw Exception('僅設備擁有者可註銷');
      }
      final sn = device.sn;
      final id = device.id!;
      // 先刪除 FK 關聯：ActiveServicePoint（device 配對時會建立）
      await ActiveServicePoint.db.deleteWhere(
        session,
        where: (t) => t.deviceId.equals(id),
      );
      final deleted = await Device.db.deleteRow(session, device);
      final ok = await removeDeviceFromMqttPasswd(sn);
      if (!ok) {
        session.log(
          'removeDeviceFromMqttPasswd failed for $sn. 請手動執行 revoke-mqtt-user.sh $sn',
          level: LogLevel.warning,
        );
      }
      return deleted;
    } catch (e) {
      DbErrorHandler.handleUpdateError(e, session);
      rethrow;
    }
  }


  /// 僅回傳當前使用者綁定的設備（Dashboard 等處使用）
  Future<List<Device>?> getMyDevices(Session session) async {
    try {
      final authUserId = session.currentAuthUserId;
      if (authUserId == null) return [];
      return await Device.db.find(
        session,
        where: (t) => t.authUserId.equals(authUserId),
      );
    } catch (e) {
      DbErrorHandler.handleUpdateError(e, session);
      rethrow;
    }
  }

  /// 即時串流：當 MQTT telemetry 寫入 DB 時推送最新量測值給 Flutter
  Stream<List<ActiveServicePoint>> watchTelemetry(Session session) async* {
    yield await getMyServicePointsWithTelemetry(session);
    await for (final _ in telemetryUpdateStream) {
      yield await getMyServicePointsWithTelemetry(session);
    }
  }

  /// 當前使用者所有設備的最新量測值（一次呼叫取得全部，適合多設備優化）
  Future<List<ActiveServicePoint>> getMyServicePointsWithTelemetry(Session session) async {
    try {
      final authUserId = session.currentAuthUserId;
      if (authUserId == null) return [];
      return await ActiveServicePoint.db.find(
        session,
        where: (t) => t.device.authUserId.equals(authUserId) & t.isPaid.equals(true),
        include: ActiveServicePoint.include(
          device: Device.include(),
          feature: DeviceFeatureName.include(),
        ),
      );
    } catch (e) {
      DbErrorHandler.handleUpdateError(e, session);
      rethrow;
    }
  }


  Future<ActiveServicePoint?> getMyServicePointsWithTelemetryByID(Session session, int id) async {
    try {
      final authUserId = session.currentAuthUserId;
      if (authUserId == null) return null;
      return await ActiveServicePoint.db.findById(session, id);
    } catch (e) {
      DbErrorHandler.handleUpdateError(e, session);
      rethrow;
    }
  }


  Future<List<Device>?> getByProduct(Session session, int productId) async {
    try {
      return await Device.db.find(session, where: (t) => t.productId.equals(productId));
    } catch (e) {
      DbErrorHandler.handleUpdateError(e, session);
      rethrow;
    }
  }

}

import 'package:serverpod/serverpod.dart';
import 'package:synclinkiotapp_server/src/generated/protocol.dart';
import 'package:synclinkiotapp_server/src/helper/database_exception.dart';

class DeviceFeatureNameEndpoint extends Endpoint {

  Future<DeviceFeatureName?> create(Session session, DeviceFeatureName featureName) async {
    try {
      return await DeviceFeatureName.db.insertRow(session, featureName);
    } catch (e) {
      DbErrorHandler.handleUpdateError(e, session);
      rethrow; // 捕捉任何意外的資料庫寫入錯誤
    }
  }

  Future<DeviceFeatureName?> update(Session session, DeviceFeatureName featureName) async {
    try {
      return await DeviceFeatureName.db.updateRow(session, featureName);
    } catch (e) {
      DbErrorHandler.handleUpdateError(e, session);
      rethrow; // 捕捉任何意外的資料庫寫入錯誤
    }
  }

  Future<DeviceFeatureName?> delete(Session session, DeviceFeatureName featureName) async {
    try {
      return await DeviceFeatureName.db.deleteRow(session, featureName);
    } catch (e) {
      DbErrorHandler.handleUpdateError(e, session);
      rethrow; // 捕捉任何意外的資料庫寫入錯誤
    }
  }

  Future<List<DeviceFeatureName>?> getAll(Session session) async {
    try {
      return await DeviceFeatureName.db.find(session);
    } catch (e) {
      DbErrorHandler.handleUpdateError(e, session);
      rethrow; // 捕捉任何意外的資料庫查詢錯誤
    }
  }

  Future<DeviceFeatureName?> getById(Session session, int id) async {
    try {
      return await DeviceFeatureName.db.findById(session, id);
    } catch (e) {
      DbErrorHandler.handleUpdateError(e, session);
      rethrow; // 捕捉任何意外的資料庫查詢錯誤
    }
  }

  Future<DeviceFeatureName?> getByName(Session session, String name) async {
    try {
      return await DeviceFeatureName.db.findFirstRow(session, where: (t) => t.name.equals(name));
    } catch (e) {
      DbErrorHandler.handleUpdateError(e, session);
      rethrow; // 捕捉任何意外的資料庫查詢錯誤
    }
  }

  Future<List<DeviceFeatureName>> getByFeatureType(Session session, DeviceFeatureType featureType) async {
    try {
      return await DeviceFeatureName.db.find(session, where: (t) => t.featureType.equals(featureType));
    } catch (e) {
      DbErrorHandler.handleUpdateError(e, session);
      rethrow; // 捕捉任何意外的資料庫查詢錯誤
    }
  }
}
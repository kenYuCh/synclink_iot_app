import 'package:serverpod/serverpod.dart';

class DbErrorHandler {
  /// 將資料庫異常轉換為業務邏輯狀態
  static void handleUpdateError(dynamic e, Session session) {
    if (e is DatabaseQueryException) {
      switch (e.code) {
        case '23505': // Unique Violation
          session.log('Unique Violation(code: ${e.code}): ${e.detail ?? 'Unique Violation'}');
          break;
        case '23503': // Foreign Key Violation
          session.log('ForeignKey Violation(code: ${e.code}): ${e.detail ?? 'ForeignKey Violation'}');
          break;
        default:
          session.log('Unknown Error(code: ${e.code}): ${e.detail ?? 'Unknown error'}');
          break;
      }
    } else {
      session.log('Unknown Error: ${e.toString()}');
    }
  }
}

/*
使用方式（DbErrorHandler）

在 Endpoint / Service 內捕獲資料庫異常後呼叫：
  try {
    await Device.db.updateRow(session, device);
  } catch (e) {
    DbErrorHandler.handleUpdateError(e, session);
    rethrow;
  }
*/


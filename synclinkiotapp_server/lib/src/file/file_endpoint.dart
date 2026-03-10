import 'package:serverpod/serverpod.dart';
import 'package:synclinkiotapp_server/src/auth/authenticated_endpoint.dart';
import 'package:synclinkiotapp_server/src/generated/protocol.dart';

/// 檔案管理：上傳、刪除
class FileEndpoint extends AuthenticatedEndpoint {
  static const _storageId = 'public';
  static const _pathPrefix = 'room';

  /// 建立上傳：先建立 StoredFile 紀錄，回傳供 Client 呼叫 getUploadDescriptionForFile 取得上傳描述
  Future<StoredFile?> createUpload(
    Session session, {
    required int? roomId,
    required String filename,
    required String contentType,
  }) async {
    final authUserId = session.currentAuthUserId;
    if (authUserId == null) throw Exception('需先登入');
    final path = '$_pathPrefix/${roomId ?? "general"}/${DateTime.now().millisecondsSinceEpoch}_$filename';
    return await StoredFile.db.insertRow(
      session,
      StoredFile(
        filename: filename,
        contentType: contentType,
        storagePath: path,
        sizeBytes: 0,
        uploadedById: authUserId,
        roomId: roomId,
      ),
    );
  }

  /// 取得檔案上傳描述（Client 上傳前呼叫）
  Future<String?> getUploadDescriptionForFile(
    Session session,
    int fileId,
  ) async {
    final authUserId = session.currentAuthUserId;
    if (authUserId == null) throw Exception('需先登入');
    final file = await StoredFile.db.findById(session, fileId);
    if (file == null || file.uploadedById != authUserId) return null;
    return await session.storage.createDirectFileUploadDescription(
      storageId: _storageId,
      path: file.storagePath,
    );
  }

  /// 驗證上傳完成，回傳 StoredFile
  Future<StoredFile?> verifyUpload(Session session, int fileId) async {
    final file = await StoredFile.db.findById(session, fileId);
    if (file == null) return null;
    final exists = await session.storage.fileExists(
      storageId: _storageId,
      path: file.storagePath,
    );
    if (!exists) return null;
    return file;
  }

  /// 刪除檔案
  Future<bool> deleteFile(Session session, int fileId) async {
    final authUserId = session.currentAuthUserId;
    if (authUserId == null) throw Exception('需先登入');
    final file = await StoredFile.db.findById(session, fileId);
    if (file == null) return false;
    if (file.uploadedById != authUserId) throw Exception('僅上傳者可刪除');
    try {
      await session.storage.deleteFile(
        storageId: _storageId,
        path: file.storagePath,
      );
    } catch (_) {}
    await StoredFile.db.deleteRow(session, file);
    return true;
  }

  /// 取得檔案公開 URL（僅房內檔案需驗證成員）
  Future<String?> getFileUrl(Session session, int fileId) async {
    final file = await StoredFile.db.findById(session, fileId);
    if (file == null) return null;
    if (file.roomId != null) {
      final authUserId = session.currentAuthUserId;
      if (authUserId == null) return null;
      final m = await StreamRoomMember.db.findFirstRow(
        session,
        where: (t) =>
            t.roomId.equals(file.roomId!) &
            t.memberId.equals(authUserId) &
            t.status.equals('active'),
      );
      if (m == null) return null;
    }
    return (await session.storage.getPublicUrl(
      storageId: _storageId,
      path: file.storagePath,
    ))?.toString();
  }
}

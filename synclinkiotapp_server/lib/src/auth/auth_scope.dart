

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:synclinkiotapp_server/src/generated/protocol.dart';

/**
 * 管理自定義 AuthUser 表的權限
 * 
 * @param session
 * @param role
 * @return
 * @throws Exception
 * @throws Exception
 */
class AuthScope {
  static Future<AuthUser?> updateUserRole(Session session, UserRole role) async {
    final authUserId = session.authenticated!.authUserId;
    final authUser = await AuthUser.db.findById(session, authUserId);
    if (authUser != null) {
      authUser.scopeNames.add(role.name);
      return await AuthUser.db.updateRow(session, authUser);
    }
    return null;
  }

  static Future<AuthUser?> removeUserRole(Session session, UserRole role) async {
    final authId = session.authenticated!.authUserId;
    final authUser = await AuthUser.db.findById(session, authId);
    if (authUser != null) {
      authUser.scopeNames.remove(role.name);
      return await AuthUser.db.updateRow(session, authUser);
    }
    return null;
  }

  static Future<AuthUser?> clearUserRoles(Session session) async {
    final authUserId = session.authenticated!.authUserId;
    final authUser = await AuthUser.db.findById(session, authUserId);
    if (authUser != null) {
      authUser.scopeNames.clear();
      return await AuthUser.db.updateRow(session, authUser);
    }
    return null;
  }
}



/*

authId（String）
用途：認證 key 的 ID，對應目前這個登入所用的 認證方式 / token
型別：String
意義：標識「這次登入」用的認證來源（例如某個 Email 帳號、Google 帳號的登入紀錄），不是使用者本身


authUserId（UuidValue）
用途：目前登入者的 使用者 ID
型別：UuidValue
意義：對應 AuthUser 的主鍵（AuthUser.id），是系統中同一使用者的唯一識別


authId: 認證 key/token 的 ID	登入 session、token 管理
authUserId	使用者的 ID（AuthUser.id）	查使用者、權限、關聯資料（Device、Profile、Group 的 authUserId）

查 AuthUser、或用 FK 比對（如 Device.authUserId、Profile.authUserId）時，應使用 authUserId
只有處理認證機制、token 相關邏輯時，才使用 authId






*/
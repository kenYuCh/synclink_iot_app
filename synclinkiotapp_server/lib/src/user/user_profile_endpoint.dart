import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:synclinkiotapp_server/src/helper/database_exception.dart';

class UserProfileEditEndpoint extends UserProfileEditBaseEndpoint {
  @override
  bool get requireLogin => true;

  Future<UserProfile?> findById(Session session, UuidValue authUserId) async {
    try {
      final authUserId = session.authenticated?.authUserId;
      if (authUserId == null) return null;
      return await UserProfile.db.findById(session, authUserId);
    } catch (e) {
      DbErrorHandler.handleUpdateError(e, session);
      return null;
    }
  }

  Future<UserProfile?> update(Session session, UserProfile userProfile) async {
    try {
      final authUserId = session.authenticated?.authUserId;
      if(authUserId == null) return null;
      return await UserProfile.db.updateRow(session, userProfile);
    } catch (e) {
      DbErrorHandler.handleUpdateError(e, session);
      return null;
    }
  }

  // 刪除使用者
  Future<bool> delete(Session session) async {
    try {
      final authUserId = session.authenticated?.authUserId;
      if (authUserId == null) return false;
      await AuthServices.instance.userProfiles.deleteProfileForUser(session, authUserId);
      return true;
    } catch (e) {
      DbErrorHandler.handleUpdateError(e, session);
      return false;
    }
  }
}


/*

*/
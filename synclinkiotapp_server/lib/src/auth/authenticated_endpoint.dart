// lib/src/endpoints/base/authenticated_endpoint.dart
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:synclinkiotapp_server/src/generated/protocol.dart';

abstract class AuthenticatedEndpoint extends Endpoint {
  @override
  bool get requireLogin => true; // 這裡擋住，子類別就全擋住了
  
  Set<Scope> get isSystem => {Scope(UserRole.system.name), Scope(UserRole.admin.name), Scope(UserRole.member.name), Scope(UserRole.guest.name)};
  Set<Scope> get isAdmin => {Scope(UserRole.admin.name), Scope(UserRole.member.name)};
  Set<Scope> get isMember => {Scope(UserRole.member.name)};
  Set<Scope> get isGuest => {Scope(UserRole.guest.name)};

  Future<void> checkScopes(Session session) async {
    final scopes = session.authenticated!.scopes;
    
    if (!scopes.containsAll(requiredScopes)) {
      throw Exception('無權限');
    }
    return;
  }

  Future<UuidValue?> getAuthUserId(Session session) async {
    return session.authenticated?.authUserId;
  }
  

}

/// Extension：取得當前登入者的 AuthUser.id（避免在 Endpoint 上新增方法被 Serverpod 當成 RPC）
extension SessionAuthExtension on Session {
  UuidValue? get currentAuthUserId => authenticated?.authUserId;
}

// auth_provider.dart
import 'package:flutter_riverpod/legacy.dart';
import '../../../main.dart'; // 確保能存取到 sessionManager
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

final authProvider = StateNotifierProvider<AuthNotifier, bool>((ref) {
  return AuthNotifier();
});

class AuthNotifier extends StateNotifier<bool> {
  AuthNotifier() : super(client.auth.isAuthenticated) {
    // 監聽 Serverpod Session 變化
    client.auth.authInfoListenable.addListener(_update);
  }
  void _update() {
    state = client.auth.isAuthenticated;
  }
  Future<void> logout() async {
    await client.auth.signOutDevice();
    state = false;
  }
  @override
  void dispose() {
    client.auth.authInfoListenable.removeListener(_update);
    super.dispose();
  }
}

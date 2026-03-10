
import 'package:flutter/foundation.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:synclinkiotapp_flutter/main.dart';

class AuthService {
  Future<bool> signOut() async {
    try {
      // 1. 呼叫 Serverpod 內建的登出
      // 這會清除本地的 Key 並通知後端 Session 失效
      return await client.authSessionManager.signOutDevice();
    } catch (e) {
      if (kDebugMode) {
        print('登出失敗: $e');
      }
      return false;
    }
  }
}

// itmer ghositm er 



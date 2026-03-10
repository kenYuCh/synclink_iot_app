

import 'dart:async';

import 'package:serverpod/serverpod.dart';

class AutomaticTimer {
  final Session session;
  AutomaticTimer(this.session);
  void runTimer() {
    Timer.periodic(const Duration(minutes: 5), (timer) {
      // 這裡要注意：Timer 不會提供 session，
      // 如果需要存取資料庫，需手動建立一個內部 Session
      _checkDeviceStatus();
    });
  
  }

}


Future<void> _checkDeviceStatus() async {
  // 使用 Serverpod 內部的 Session 進行資料庫操作
  var session = await Serverpod.instance.createSession();
  try {
    print('正在執行定時任務...');
  } catch (e) {
    session.log('定時任務出錯: $e', level: LogLevel.error);
  } finally {
    // 務必關閉 session 以釋放資源
    await session.close();
  }
}



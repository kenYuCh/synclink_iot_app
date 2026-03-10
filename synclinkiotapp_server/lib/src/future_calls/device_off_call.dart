import 'package:serverpod/serverpod.dart';
import 'package:synclinkiotapp_server/src/generated/protocol.dart';

class DeviceOffCall extends FutureCall<AutomationRule> {
  @override
  Future<void> invoke(Session session, AutomationRule? object) async {
    if (object != null) {
      print('正在關閉設備: ${object.id}');
      // 執行關閉邏輯...
    }
  }
}

/*

pod.registerFutureCall(DeviceOffCall(), 'deviceOffCall');

*/


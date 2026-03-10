import 'package:serverpod/serverpod.dart';
class TestEndpoint extends Endpoint {
  Future<String> getTest(Session session) async {
    return 'test';
  //   print(aModel);
  }
  Future<void> setTest(Session session) async {
    print('setTest1');
  }
}

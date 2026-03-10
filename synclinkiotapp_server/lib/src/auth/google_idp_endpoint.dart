import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/providers/google.dart';

class GoogleIdpEndpoint extends GoogleIdpBaseEndpoint{
  //
  @override
  Future<AuthSuccess> login(Session session, {required String? accessToken, required String idToken}) async {
    return super.login(session, idToken: idToken, accessToken: accessToken);
  }
  
}









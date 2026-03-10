
import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server.dart';
import 'package:serverpod/serverpod.dart';
import 'package:synclinkiotapp_server/src/generated/protocol.dart';

class SMTPEndpoint extends Endpoint {
  Future<void> _sendRegistrationCode(
    Session session, {
    required String email,
    required UuidValue accountRequestId,
    required String verificationCode,
    required Transaction? transaction,
  }) async {
    final smtp = SMTP(enable: true, host: 'smtp.gmail.com', port: 587, username: 'test@test.com', password: 'test');
    final smtpJson = session.serverpod.getPassword('smtp');
    if (smtpJson == null) {
      session.log('錯誤: 找不到 SMTP 配置', level: LogLevel.error);
      return;
    }
  }
}
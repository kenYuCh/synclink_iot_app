import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:intl/intl.dart';
import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server.dart';
import 'package:serverpod/serverpod.dart' hide Message;
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';
import 'package:serverpod_auth_idp_server/providers/google.dart';
import 'package:synclinkiotapp_server/src/future_calls/rule_engine_call.dart';
import 'package:synclinkiotapp_server/src/helper/time_helper.dart';
import 'package:synclinkiotapp_server/src/helper/timescaledb_repo.dart';
import 'package:synclinkiotapp_server/src/web/routes/api_router.dart';
import 'src/generated/endpoints.dart';
import 'src/generated/protocol.dart';
import 'src/web/routes/app_config_route.dart';
import 'src/web/routes/root.dart';
import 'src/mqtts/mqtts_telemetry_bridge.dart';

// import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart' as auth;
/// The starting point of the Serverpod server.
/// 

void run(List<String> args) async {
  // Initialize Serverpod and connect it with your generated code.
  final pod = Serverpod(
    args,
    Protocol(),
    Endpoints(),
  
  );
  
  initializeFutureCalls(pod);
  // .... 
  // 
  



  // Initialize authentication services for the server.
  // Token managers will be used to validate and issue authentication keys,
  // and the identity providers will be the authentication options available for users.
  pod.initializeAuthServices(
    tokenManagerBuilders: [
      // Use JWT for authentication keys towards the server.
      // JwtConfigFromPasswords(),
      JwtConfig(
        // Pepper used to hash the refresh token secret.
        refreshTokenHashPepper: pod.getPassword('jwtRefreshTokenHashPepper')!,
        // Algorithm used to sign the tokens (`hmacSha512` or `ecdsaSha512`).
        algorithm: JwtAlgorithm.hmacSha512(
          // Private key to sign the tokens. Must be a valid HMAC SHA-512 key.
          SecretKey(pod.getPassword('jwtHmacSha512PrivateKey')!),
        ),
        // Access Token：使用者每次發起請求時攜帶的 Token。
        // 建議設定較短，例如 1 小時，提高安全性。
        accessTokenLifetime:Duration(minutes: 5),
        // Refresh Token：當 Access Token 過期時，App 用來自動換領新 Access Token 的憑證。
        // 這決定了使用者「多久需要重新登入一次」。例如 30 天。
        refreshTokenLifetime:Duration(days: 1),
        
      ),
    ],
    identityProviderBuilders: [
      // Configure the email identity provider for email/password authentication.
      EmailIdpConfigFromPasswords(
        sendRegistrationVerificationCode: _sendRegistrationCode,
        sendPasswordResetVerificationCode: _sendPasswordResetCode,
        //註冊郵件驗證碼的有效時間。
        registrationVerificationCodeLifetime: Duration(minutes: 5),
        //重置密碼郵件驗證碼的有效時間。
        passwordResetVerificationCodeLifetime: Duration(minutes: 5),
        passwordResetVerificationCodeAllowedAttempts: 5,
        onPasswordResetCompleted: (session, {required emailAccountId, required transaction}) {
          session.log('密碼重置完成: $emailAccountId');
          session.log('transaction: $transaction');
        },
        passwordValidationFunction: (password) {
          print("password: $password");
          return true;
        },
      ),
      GoogleIdpConfig(
        clientSecret: GoogleClientSecret.fromJsonFile(
          File('config/google_client_secret.json'),
        ),
        getExtraGoogleInfoCallback: (
          session, {
          required accessToken, required accountDetails,required transaction,
        }) async {
          session.log('accessToken: $accessToken');
          session.log('accountDetails: $accountDetails');
          session.log('transaction: $transaction');
        },
        googleAccountDetailsValidation: (GoogleAccountDetails accountDetails) {
          print("accountDetails: $accountDetails");
        },
       
      ),
    ],
    authUsersConfig: AuthUsersConfig(
      onAfterAuthUserCreated: (session, authUser, {required transaction}) {
        // Do something with the new auth user (e.g. create related data)
      },
      onBeforeAuthUserCreated: (session, scopes, blocked, {required transaction}) {
        return (scopes: {...scopes, Scope(UserRole.member.name)}, blocked: blocked);
      },
    ),
  );

  // final googleSecretJson = File('config/google_client_secret.json').readAsStringSync();

  // Setup a default page at the web root.
  // These are used by the default page.
  pod.webServer.addRoute(RootRoute(), '/');
  pod.webServer.addRoute(RootRoute(), '/index.html');
  pod.webServer.addRoute(ApiRuleCrudModule(), '/api/rule');

  // .....
  // ..... 
  // .....
  // .....



  // Serve all files in the web/static relative directory under /.
  // These are used by the default web page.
  final root = Directory(Uri(path: 'web/static').toFilePath());
  pod.webServer.addRoute(StaticRoute.directory(root));

  // Setup the app config route.
  // We build this configuration based on the servers api url and serve it to
  // the flutter app.
  pod.webServer.addRoute(
    AppConfigRoute(apiConfig: pod.config.apiServer),
    '/app/assets/assets/config.json',
  );

  // Checks if the flutter web app has been built and serves it if it has.
  final appDir = Directory(Uri(path: 'web/app').toFilePath());
  if (appDir.existsSync()) {
    // Serve the flutter web app under the /app path.
    pod.webServer.addRoute(
      FlutterRoute(
        Directory(
          Uri(path: 'web/app').toFilePath(),
        ),
      ),
      '/app',
    );
  } else {
    // If the flutter web app has not been built, serve the build app page.
    pod.webServer.addRoute(
      StaticRoute.file(
        File(
          Uri(path: 'web/pages/build_flutter_app.html').toFilePath(),
        ),
      ),
      '/app/**',
    );
  }
  // final result = pod.getPassword('smtp');
  // print("result: $result");
  // final result = utf8.encode("mqtt_secret_pwd_hash_pepper");
  // final digest = sha256.convert(result);
  // print("digest: $digest");
  // final result = pod.getPassword('mqttSecretPwdHashPepper');
  // print("result: $result");

  // MQTT 連線 + Telemetry 攝取（僅儲存已註冊設備數據）
  final mqtts = TelemetryIngestBridge(pod);
  await mqtts.initialize();


  try {
    initPool();
    timescaledbInitializeTable();
    print("✅ TimescaleDB 初始化完成");
    // timescaledb 插入測試資料
    // testTimescaledbInsert();
  } catch (e) {
    print("❌ TimescaleDB 初始化失敗: $e");
  }
  await pod.start();
}

void _sendRegistrationCode(
  Session session, {
  required String email,
  required UuidValue accountRequestId,
  required String verificationCode,
  required Transaction? transaction,
}) async {
  // NOTE: Here you call your mail service to send the verification code to
  // the user. For testing, we will just log the verification code.
  session.log('[EmailIdp] Registration code ($email): $verificationCode');
  final smtpJson = session.serverpod.getPassword('smtp');
  if (smtpJson == null) {
    session.log('錯誤: 找不到 SMTP 配置', level: LogLevel.error);
    return;
  }
  final smtp = SMTP.fromJson(jsonDecode(smtpJson));
  final smtpConfig = SMTP(
    enable: smtp.enable,
    host: smtp.host,
    port: smtp.port,
    username: smtp.username,
    password: smtp.password,
    from: smtp.from,
  );
  final smtpServer = SmtpServer(
    smtpConfig.host,
    port: smtpConfig.port,
    username: smtpConfig.username,
    password: smtpConfig.password,
  ); // zX7798735@zx
  // 4. 建立郵件內容
  final message = Message()
    ..from = Address(smtpConfig.username!, 'Synclink IoT System')
    ..recipients.add(email)
    ..subject = 'Synclink IoT 驗證碼'
    ..text =
        '你的驗證碼是: $verificationCode'; // 若要發送 HTML，改用 ..html = '<h1>Hello</h1>'
  // 5. 執行發送
  try {
    final sendReport = await send(message, smtpServer);
    session.log('郵件發送成功: ${sendReport.toString()}');
  } on MailerException catch (e) {
    session.log('郵件發送失敗: $e', level: LogLevel.error);
    for (var p in e.problems) {
      session.log('詳細問題: ${p.code}: ${p.msg}', level: LogLevel.error);
    }
  }
}

void _sendPasswordResetCode(
  Session session, {
  required String email,
  required UuidValue passwordResetRequestId,
  required String verificationCode,
  required Transaction? transaction,
}) async {
  // NOTE: Here you call your mail service to send the verification code to
  // the user. For testing, we will just log the verification code.
  session.log('[EmailIdp] Password reset code ($email): $verificationCode');
  final smtpJson = session.serverpod.getPassword('smtp');
  if (smtpJson == null) {
    session.log('錯誤: 找不到 SMTP 配置', level: LogLevel.error);
    return;
  }
  final smtp = SMTP.fromJson(jsonDecode(smtpJson));
  final smtpConfig = SMTP(
    enable: smtp.enable,
    host: smtp.host,
    port: smtp.port,
    username: smtp.username,
    password: smtp.password,
    from: smtp.from,
  );
  final smtpServer = SmtpServer(
    smtpConfig.host,
    port: smtpConfig.port,
    username: smtpConfig.username,
    password: smtpConfig.password,
  );
  final message = Message()
    ..from = Address(smtpConfig.username!, '你的名稱')
    ..recipients.add(email)
    ..subject = 'Synclink IoT 驗證碼'
    ..text =
        '你的驗證碼是: $verificationCode'; // 若要發送 HTML，改用 ..html = '<h1>Hello</h1>'
  try {
    final sendReport = await send(message, smtpServer);
    session.log('郵件發送成功: ${sendReport.toString()}');
  } on MailerException catch (e) {
    session.log('郵件發送失敗: $e', level: LogLevel.error);
    for (var p in e.problems) {
      session.log('詳細問題: ${p.code}: ${p.msg}', level: LogLevel.error);
    }
  }
}

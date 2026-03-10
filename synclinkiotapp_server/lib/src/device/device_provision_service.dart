// 配對相關共用邏輯
import 'dart:convert';
import 'dart:io';
import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';

/// 從 Mosquitto passwd 移除使用者（設備註銷時呼叫）
/// username 通常為設備 SN；需設 MQTT_DEPLOY_DIR
/// 成功回傳 true；未設定或失敗回傳 false
Future<bool> removeDeviceFromMqttPasswd(String username) async {
  final deployDir = Platform.environment['MQTT_DEPLOY_DIR'];
  if (deployDir == null || deployDir.isEmpty) return false;
  final passwdFile = File('$deployDir/passwd');
  if (!await passwdFile.exists()) return false;
  try {
    final result = await Process.run(
      'docker',
      [
        'run',
        '--rm',
        '-v',
        '$deployDir:/data',
        'eclipse-mosquitto:2.0',
        'mosquitto_passwd',
        '-D',
        '/data/passwd',
        username,
      ],
      runInShell: false,
    );
    return result.exitCode == 0;
  } catch (_) {
    return false;
  }
}

/// 將設備帳密寫入 Mosquitto passwd（供 8884 帳密登入）
/// 需設環境變數 MQTT_DEPLOY_DIR = deploy/mqtt 的絕對路徑
/// 成功回傳 true；未設定或失敗回傳 false（不阻擋配對流程）
Future<bool> addDeviceToMqttPasswd(String username, String password) async {
  final deployDir = Platform.environment['MQTT_DEPLOY_DIR'];
  if (deployDir == null || deployDir.isEmpty) return false;
  final passwdFile = File('$deployDir/passwd');
  if (!await passwdFile.exists()) return false;
  try {
    final result = await Process.run(
      'docker',
      [
        'run',
        '--rm',
        '-v',
        '$deployDir:/data',
        'eclipse-mosquitto:2.0',
        'mosquitto_passwd',
        '-b',
        '/data/passwd',
        username,
        password,
      ],
      runInShell: false,
    );
    return result.exitCode == 0;
  } catch (_) {
    return false;
  }
}
/// 產生設備專用 MQTT 密碼：HMAC-SHA256(salt, sn)
String computeDeviceSecret(Session session, String sn) {
  final pepper = session.serverpod.getPassword('mqttSecretPwdHashPepper') ?? 'default_pepper_change_me';
  final key = utf8.encode(pepper);
  final bytes = utf8.encode(sn);
  final hmac = Hmac(sha256, key);
  final digest = hmac.convert(bytes);
  return digest.toString();
}

/// 取得 MQTT Broker 連線資訊
///
/// 埠位區分（對應 mosquitto.conf）：
/// - [port] 8884：MQTTS 僅帳密，無須客戶端憑證（設備/App/Server 登入用）
/// - [tlsPort] 8883：MQTTS mTLS，須客戶端憑證 + use_identity_as_username（Broker 以 CN 當 username）
({String host, int port, int tlsPort}) getMqttBrokerConfig() {
  var host = Platform.environment['MQTT_BROKER_HOST'] ?? '192.168.1.133';
  if (host == '127.0.0.1' || host == 'localhost') host = '192.168.1.133';
  final port =
      int.tryParse(Platform.environment['MQTT_BROKER_PORT'] ?? '8884') ?? 8884;
  final tlsPort =
      int.tryParse(Platform.environment['MQTT_BROKER_PORT_MTLS'] ?? '8883') ?? 8883;
  return (host: host, port: port, tlsPort: tlsPort);
}

/// 建立完整 MQTT 憑證 JSON（含 mqtts URL、帳密）
/// mqttsUrl 使用 port 8884（僅帳密），8883 為 mTLS 需客戶端憑證
Map<String, dynamic> buildMqttCredentials({
  required String sn,
  required String deviceSecret,
  required String host,
  required int port,
  required int tlsPort,
}) {
  return {
    'deviceSecret': deviceSecret,
    'mqttHost': host,
    'mqttPort': port,
    'mqttsUrl': 'mqtts://$host:$port',
    'clientId': sn,
    'username': sn,
    'password': deviceSecret,
  };
}

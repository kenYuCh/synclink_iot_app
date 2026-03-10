// MQTTS 連線設定
import 'dart:io';

/// 取得 CA 憑證路徑
String? getMqttCaCertPath() {
  final deployDir = Platform.environment['MQTT_DEPLOY_DIR'];
  if (deployDir == null || deployDir.isEmpty) return null;
  return '$deployDir/certs/ca.crt';
}

/// 取得客戶端憑證路徑（8883 mTLS 用，use_identity_as_username）
String? getMqttClientCertPath(String clientName) {
  final deployDir = Platform.environment['MQTT_DEPLOY_DIR'];
  if (deployDir == null || deployDir.isEmpty) return null;
  return '$deployDir/certs/clients/$clientName/client.crt';
}

String? getMqttClientKeyPath(String clientName) {
  final deployDir = Platform.environment['MQTT_DEPLOY_DIR'];
  if (deployDir == null || deployDir.isEmpty) return null;
  return '$deployDir/certs/clients/$clientName/client.key';
}

/// 建立 SecurityContext 供 8884 連線（僅帳密，無須客戶端憑證）
/// 僅需 CA 以驗證 Broker 的 server 憑證
SecurityContext? createMqttSecurityContextForPasswordAuth() {
  final caPath = getMqttCaCertPath();
  if (caPath == null || !File(caPath).existsSync()) return null;
  try {
    final ctx = SecurityContext();
    ctx.setTrustedCertificates(caPath);
    return ctx;
  } catch (_) {
    return null;
  }
}

/// 建立 SecurityContext 供 8883 mTLS 連線（須客戶端憑證 + use_identity_as_username）
/// CA + client cert + client key；Broker 以憑證 CN 當 username
SecurityContext? createMqttSecurityContextForMtls(String clientName) {
  final caPath = getMqttCaCertPath();
  final certPath = getMqttClientCertPath(clientName);
  final keyPath = getMqttClientKeyPath(clientName);
  if (caPath == null ||
      certPath == null ||
      keyPath == null ||
      !File(caPath).existsSync() ||
      !File(certPath).existsSync() ||
      !File(keyPath).existsSync()) {
    return null;
  }
  try {
    final ctx = SecurityContext();
    ctx.setTrustedCertificates(caPath);
    ctx.useCertificateChain(certPath);
    ctx.usePrivateKey(keyPath);
    return ctx;
  } catch (_) {
    return null;
  }
}

/// @deprecated 請改用 createMqttSecurityContextForPasswordAuth（8884）或 createMqttSecurityContextForMtls（8883）
SecurityContext? createMqttSecurityContext() =>
    createMqttSecurityContextForPasswordAuth();

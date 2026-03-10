import 'dart:convert';
import 'package:serverpod/serverpod.dart';
import 'package:synclinkiotapp_server/src/auth/authenticated_endpoint.dart';
import 'package:synclinkiotapp_server/src/device/device_provision_service.dart';
import 'package:synclinkiotapp_server/src/generated/protocol.dart';

/// 配對流程對應 device_paired.md
/// - 路徑 A/B：requestPairingToken（前端取得 Token）→ activateDevice（設備連網後激活）
/// - 路徑 C（掃碼/直接）：provision（前端一次完成，取得憑證傳給設備）
class DeviceProvisionEndpoint extends AuthenticatedEndpoint {
  static const _pairingTokenLifetime = Duration(minutes: 10);
  static const _pairingCachePrefix = 'pairing:';
  /// 【授權階段】前端請求配對：用戶 A 想綁定設備 B
  /// 回傳臨時 Pairing Token，供前端經 BLE/Wi-Fi AP 傳給設備
  Future<String?> requestPairingToken(
    Session session,
    String sn,
    String modelName,
  ) async {
    final authUserId = session.currentAuthUserId;
    if (authUserId == null) {
      throw Exception('需先登入');
    }
    final product = await Product.db.findFirstRow(
      session,
      where: (t) => t.model.equals(modelName),
    );
    if (product == null) {
      session.log('$modelName not found in database');
      return null;
    }
    final existingDevice = await Device.db.findFirstRow(
      session,
      where: (t) => t.sn.equals(sn),
    );
    if (existingDevice != null &&
        existingDevice.authUserId != authUserId) {
      throw Exception('此設備已被其他使用者綁定，不可重複註冊');
    }
    final token = const Uuid().v4();
    final payloadJson = jsonEncode({
      'authUserId': authUserId.toString(),
      'sn': sn,
      'modelName': modelName,
    });
    await _putPairingCache(
      session,
      '$_pairingCachePrefix$token',
      CacheValue(stringValue: payloadJson),
      _pairingTokenLifetime,
    );
    return token;
  }

  /// 【綁定階段】設備連網後向後端報到
  /// 設備攜帶 SN + Token，後端驗證後完成綁定並回傳永久 Secret Key（JSON）
  /// 回傳格式：{"deviceSecret":"...","mqttHost":"...","mqttPort":8884,"clientId":"..."}
  Future<String?> activateDevice(
    Session session,
    String sn,
    String token,
  ) async {
    final cacheKey = '$_pairingCachePrefix$token';
    final cached = await session.caches.global.get<CacheValue>(cacheKey);
    if (cached == null || cached.stringValue == null) {
      session.log('Pairing token invalid or expired');
      return null;
    }
    final payload = jsonDecode(cached.stringValue!) as Map<String, dynamic>;
    if (payload['sn'] != sn) {
      session.log('Token SN mismatch');
      return null;
    }
    await session.caches.global.invalidateKey(cacheKey);
    final authUserId = UuidValue.fromString(payload['authUserId'] as String);
    final modelName = payload['modelName'] as String;
    final product = await Product.db.findFirstRow(
      session,
      where: (t) => t.model.equals(modelName),
    );
    if (product == null) return null;
    final device = await _createOrUpdateDevice(
      session,
      sn: sn,
      authUserId: authUserId,
      product: product,
      parentDeviceId: null,
    );
    if (device == null) return null;
    await _autoCreateServicePoints(
      session,
      device,
      product.defaultFeatures?.map((f) => f.id!).whereType<int>().toList() ?? [],
    );
    final deviceSecret = computeDeviceSecret(session, sn);
    final mqtt = getMqttBrokerConfig();
    await _putMqttAuthCache(session, sn, deviceSecret);
    await _syncMqttPasswd(session, sn, deviceSecret);
    return jsonEncode(buildMqttCredentials(
      sn: sn,
      deviceSecret: deviceSecret,
      host: mqtt.host,
      port: mqtt.port,
      tlsPort: mqtt.tlsPort,
    ));
  }

  /// 【直接配對】前端一次完成（如掃碼後設備已上線）
  /// 建立設備並回傳 MQTT 憑證，供 App 經 Wi-Fi AP 傳給設備
  /// 若設備已註冊且綁定他人，則拋出例外；同使用者可更新（重新配對）
  Future<Device?> provision(
    Session session,
    String sn,
    String modelName, {
    int? parentDeviceId,
  }) async {
    final authUserId = session.currentAuthUserId;
    if (authUserId == null) {
      throw Exception('需先登入');
    }
    final product = await Product.db.findFirstRow(
      session,
      where: (t) => t.model.equals(modelName),
    );
    if (product == null) {
      session.log('$modelName not found in database');
      return null;
    }
    // 檢查設備是否已綁定
    final existingDevice = await Device.db.findFirstRow(
      session,
      where: (t) => t.sn.equals(sn),
    );
    // 檢查設備是否已綁定本用戶
    if (existingDevice != null && existingDevice.authUserId == authUserId) {
      throw Exception('此設備已綁定本用戶，不可重複註冊');
    }
    // 檢查設備是否已被其他使用者綁定
    if (existingDevice != null && existingDevice.authUserId != authUserId) {
      throw Exception('此設備已被其他使用者綁定，不可重複註冊');
    }
    // 建立或更新設備（同使用者可重新綁定，會重新寫入 passwd）
    final device = await _createOrUpdateDevice(
      session,
      sn: sn,
      authUserId: authUserId,
      product: product,
      parentDeviceId: parentDeviceId,
    );
    if (device == null) return null;
    // 建立服務點
    await _autoCreateServicePoints(
      session,
      device,
      product.defaultFeatures?.map((f) => f.id!).whereType<int>().toList() ?? [],
    );
    // 計算設備密碼
    final deviceSecret = computeDeviceSecret(session, sn);
    // 寫入 MQTT 認證快取
    await _putMqttAuthCache(session, sn, deviceSecret);
    // 同步 MQTT 密碼
    await _syncMqttPasswd(session, sn, deviceSecret);
    return device;
  }

  /// 取得已配對設備的 MQTT 憑證（供 App 經 Wi-Fi AP 傳給設備）
  /// 回傳 JSON：{"deviceSecret":"...","mqttHost":"...","mqttPort":8884,"clientId":"..."}
  Future<String?> getDeviceCredentials(
    Session session,
    String sn,
  ) async {
    if (session.authenticated == null) return null;
    final authUserId = session.currentAuthUserId;
    if (authUserId == null) return null;
    final device = await Device.db.findFirstRow(
      session,
      where: (t) => t.sn.equals(sn) & t.authUserId.equals(authUserId),
    );
    if (device == null) return null;
    final deviceSecret = computeDeviceSecret(session, sn);
    final mqtt = getMqttBrokerConfig();
    return jsonEncode(buildMqttCredentials(
      sn: sn,
      deviceSecret: deviceSecret,
      host: mqtt.host,
      port: mqtt.port,
      tlsPort: mqtt.tlsPort,
    ));
  }

  /// 寫入 Pairing Token 快取（Redis）。兩階段配對必須依賴 Redis，失敗時拋出明確錯誤。
  Future<void> _putPairingCache(
    Session session,
    String key,
    CacheValue value,
    Duration lifetime,
  ) async {
    try {
      await session.caches.global.put(key, value, lifetime: lifetime);
    } catch (e) {
      session.log('Redis cache put failed for $key: $e', level: LogLevel.error);
      throw Exception(
        'Redis 未配置或未連線，兩階段配對需要 Redis。請確認 Redis 已啟動並在 config 中正確設定。',
      );
    }
  }

  /// 將設備帳密同步至 Mosquitto passwd。需設 MQTT_DEPLOY_DIR，失敗不阻擋流程。
  Future<void> _syncMqttPasswd(
    Session session,
    String sn,
    String deviceSecret,
  ) async {
    final ok = await addDeviceToMqttPasswd(sn, deviceSecret);
    if (!ok) {
      session.log(
        'addDeviceToMqttPasswd failed for $sn. 請設 MQTT_DEPLOY_DIR 或手動執行 gen-mqtt-passwd.sh -u $sn -P <密碼>',
        level: LogLevel.warning,
      );
    }
  }

  /// 寫入 MQTT 認證快取（Redis）。若 Redis 未配置或連線失敗，記錄 log 但不中斷流程。
  Future<void> _putMqttAuthCache(
    Session session,
    String sn,
    String deviceSecret,
  ) async {
    try {
      await session.caches.global.put(
        'mqtt_auth:$sn',
        CacheValue(stringValue: deviceSecret),
        lifetime: const Duration(days: 365),
      );
    } catch (e) {
      session.log(
        'Redis cache put failed for mqtt_auth:$sn. MQTT 認證可能無法使用。$e',
        level: LogLevel.warning,
      );
    }
  }

  Future<Device?> _createOrUpdateDevice(
    Session session, {
    required String sn,
    required UuidValue authUserId,
    required Product product,
    int? parentDeviceId,
  }) async {
    final existing = await Device.db.findFirstRow(
      session,
      where: (t) => t.sn.equals(sn),
    );
    try {
      if (existing == null) {
        final device = Device(
          sn: sn,
          authUserId: authUserId,
          productId: product.id!,
          parentDeviceId: parentDeviceId,
          status: StatusType.active.name,
          features: product.defaultFeatures ?? [],
        );
        return await Device.db.insertRow(session, device);
      }
      existing.authUserId = authUserId;
      existing.status = StatusType.active.name;
      return await Device.db.updateRow(session, existing);
    } on DatabaseQueryException catch (e) {
      if (e.code == '23503' &&
          (e.detail?.contains('serverpod_auth_core_user') ?? false)) {
        session.log(
          'AuthUser not found: $authUserId. User may need to re-login.',
          level: LogLevel.warning,
        );
        throw Exception(
          '使用者帳號不存在於系統，請重新登入後再試（AuthUser not found）',
        );
      }
      rethrow;
    }
  }

  Future<void> _autoCreateServicePoints(
    Session session,
    Device device,
    List<int> featureIds,
  ) async {
    final existingPoints = await ActiveServicePoint.db.find(
      session,
      where: (t) => t.deviceId.equals(device.id!),
    );
    final existingFeatureIds = existingPoints.map((p) => p.featureId).toSet();
    for (final fId in featureIds) {
      if (!existingFeatureIds.contains(fId)) {
        await ActiveServicePoint.db.insertRow(
          session,
          ActiveServicePoint(
            deviceId: device.id!,
            featureId: fId,
            isPaid: true,
            monthlyPrice: 5.0,
            updatedAt: DateTime.now(),
          ),
        );
      }
    }
  }
}

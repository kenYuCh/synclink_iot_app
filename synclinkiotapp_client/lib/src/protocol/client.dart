/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _i1;
import 'dart:async' as _i2;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _i3;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i4;
import 'package:synclinkiotapp_client/src/protocol/models/device/device.dart'
    as _i5;
import 'package:synclinkiotapp_client/src/protocol/models/saas/active_service_point.dart'
    as _i6;
import 'package:synclinkiotapp_client/src/protocol/models/device/device_feature.dart'
    as _i7;
import 'package:synclinkiotapp_client/src/protocol/models/device/device_deature_type.dart'
    as _i8;
import 'package:synclinkiotapp_client/src/protocol/models/file/stored_file.dart'
    as _i9;
import 'package:synclinkiotapp_client/src/protocol/models/gemini_ai.dart'
    as _i10;
import 'package:synclinkiotapp_client/src/protocol/models/group.dart' as _i11;
import 'package:synclinkiotapp_client/src/protocol/models/area.dart' as _i12;
import 'package:synclinkiotapp_client/src/protocol/models/group_member.dart'
    as _i13;
import 'package:synclinkiotapp_client/src/protocol/models/helper/timescaledb_model.dart'
    as _i14;
import 'package:synclinkiotapp_client/src/protocol/models/product/product.dart'
    as _i15;
import 'package:synclinkiotapp_client/src/protocol/models/rule/rule_model.dart'
    as _i16;
import 'package:synclinkiotapp_client/src/protocol/models/stream_room/stream_room.dart'
    as _i17;
import 'package:synclinkiotapp_client/src/protocol/models/stream_room/stream_room_message.dart'
    as _i18;
import 'package:synclinkiotapp_client/src/protocol/models/stream_room/user_stream_event.dart'
    as _i19;
import 'dart:typed_data' as _i20;
import 'protocol.dart' as _i21;

/// {@category Endpoint}
abstract class EndpointAuthenticated extends _i1.EndpointRef {
  EndpointAuthenticated(_i1.EndpointCaller caller) : super(caller);

  _i2.Future<void> checkScopes();

  _i2.Future<_i1.UuidValue?> getAuthUserId();
}

/// By extending [EmailIdpBaseEndpoint], the email identity provider endpoints
/// are made available on the server and enable the corresponding sign-in widget
/// on the client.
///
/// {@category Endpoint}
class EndpointEmailIdp extends _i3.EndpointEmailIdpBase {
  EndpointEmailIdp(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _i2.Future<_i4.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_i4.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Always returns a account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  @override
  _i2.Future<_i1.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_i1.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _i2.Future<String> verifyRegistrationCode({
    required _i1.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _i2.Future<_i4.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_i4.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _i2.Future<_i1.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_i1.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _i2.Future<String> verifyPasswordResetCode({
    required _i1.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _i2.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );
}

/// {@category Endpoint}
class EndpointGoogleIdp extends _i3.EndpointGoogleIdpBase {
  EndpointGoogleIdp(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'googleIdp';

  @override
  _i2.Future<_i4.AuthSuccess> login({
    required String? accessToken,
    required String idToken,
  }) => caller.callServerEndpoint<_i4.AuthSuccess>(
    'googleIdp',
    'login',
    {
      'accessToken': accessToken,
      'idToken': idToken,
    },
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _i4.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _i2.Future<_i4.AuthSuccess> refreshAccessToken({
    required String refreshToken,
  }) => caller.callServerEndpoint<_i4.AuthSuccess>(
    'jwtRefresh',
    'refreshAccessToken',
    {'refreshToken': refreshToken},
    authenticated: false,
  );
}

/// {@category Endpoint}
class EndpointDeviceControl extends EndpointAuthenticated {
  EndpointDeviceControl(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'deviceControl';

  _i2.Future<String> getDeviceControl() => caller.callServerEndpoint<String>(
    'deviceControl',
    'getDeviceControl',
    {},
  );

  /// Client 發送控制參數，Server 轉發至 MQTT devices/{authUserId}/op
  /// body: { "type":"op", "sn":"xxx", "target":"relay1", "payload":{...}, "ts":"..." }
  _i2.Future<void> sendDeviceOp({
    required String sn,
    required String target,
    required String payloadJson,
  }) => caller.callServerEndpoint<void>(
    'deviceControl',
    'sendDeviceOp',
    {
      'sn': sn,
      'target': target,
      'payloadJson': payloadJson,
    },
  );

  @override
  _i2.Future<void> checkScopes() => caller.callServerEndpoint<void>(
    'deviceControl',
    'checkScopes',
    {},
  );

  @override
  _i2.Future<_i1.UuidValue?> getAuthUserId() =>
      caller.callServerEndpoint<_i1.UuidValue?>(
        'deviceControl',
        'getAuthUserId',
        {},
      );
}

/// {@category Endpoint}
class EndpointDevice extends EndpointAuthenticated {
  EndpointDevice(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'device';

  _i2.Future<_i5.Device?> create(_i5.Device device) =>
      caller.callServerEndpoint<_i5.Device?>(
        'device',
        'create',
        {'device': device},
      );

  _i2.Future<_i5.Device?> update(_i5.Device device) =>
      caller.callServerEndpoint<_i5.Device?>(
        'device',
        'update',
        {'device': device},
      );

  _i2.Future<_i5.Device?> delete(int deviceId) =>
      caller.callServerEndpoint<_i5.Device?>(
        'device',
        'delete',
        {'deviceId': deviceId},
      );

  /// 僅回傳當前使用者綁定的設備（Dashboard 等處使用）
  _i2.Future<List<_i5.Device>?> getMyDevices() =>
      caller.callServerEndpoint<List<_i5.Device>?>(
        'device',
        'getMyDevices',
        {},
      );

  /// 即時串流：當 MQTT telemetry 寫入 DB 時推送最新量測值給 Flutter
  _i2.Stream<List<_i6.ActiveServicePoint>> watchTelemetry() =>
      caller.callStreamingServerEndpoint<
        _i2.Stream<List<_i6.ActiveServicePoint>>,
        List<_i6.ActiveServicePoint>
      >(
        'device',
        'watchTelemetry',
        {},
        {},
      );

  /// 當前使用者所有設備的最新量測值（一次呼叫取得全部，適合多設備優化）
  _i2.Future<List<_i6.ActiveServicePoint>> getMyServicePointsWithTelemetry() =>
      caller.callServerEndpoint<List<_i6.ActiveServicePoint>>(
        'device',
        'getMyServicePointsWithTelemetry',
        {},
      );

  _i2.Future<_i6.ActiveServicePoint?> getMyServicePointsWithTelemetryByID(
    int id,
  ) => caller.callServerEndpoint<_i6.ActiveServicePoint?>(
    'device',
    'getMyServicePointsWithTelemetryByID',
    {'id': id},
  );

  _i2.Future<List<_i5.Device>?> getByProduct(int productId) =>
      caller.callServerEndpoint<List<_i5.Device>?>(
        'device',
        'getByProduct',
        {'productId': productId},
      );

  @override
  _i2.Future<void> checkScopes() => caller.callServerEndpoint<void>(
    'device',
    'checkScopes',
    {},
  );

  @override
  _i2.Future<_i1.UuidValue?> getAuthUserId() =>
      caller.callServerEndpoint<_i1.UuidValue?>(
        'device',
        'getAuthUserId',
        {},
      );
}

/// {@category Endpoint}
class EndpointDeviceFeatureName extends _i1.EndpointRef {
  EndpointDeviceFeatureName(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'deviceFeatureName';

  _i2.Future<_i7.DeviceFeatureName?> create(
    _i7.DeviceFeatureName featureName,
  ) => caller.callServerEndpoint<_i7.DeviceFeatureName?>(
    'deviceFeatureName',
    'create',
    {'featureName': featureName},
  );

  _i2.Future<_i7.DeviceFeatureName?> update(
    _i7.DeviceFeatureName featureName,
  ) => caller.callServerEndpoint<_i7.DeviceFeatureName?>(
    'deviceFeatureName',
    'update',
    {'featureName': featureName},
  );

  _i2.Future<_i7.DeviceFeatureName?> delete(
    _i7.DeviceFeatureName featureName,
  ) => caller.callServerEndpoint<_i7.DeviceFeatureName?>(
    'deviceFeatureName',
    'delete',
    {'featureName': featureName},
  );

  _i2.Future<List<_i7.DeviceFeatureName>?> getAll() =>
      caller.callServerEndpoint<List<_i7.DeviceFeatureName>?>(
        'deviceFeatureName',
        'getAll',
        {},
      );

  _i2.Future<_i7.DeviceFeatureName?> getById(int id) =>
      caller.callServerEndpoint<_i7.DeviceFeatureName?>(
        'deviceFeatureName',
        'getById',
        {'id': id},
      );

  _i2.Future<_i7.DeviceFeatureName?> getByName(String name) =>
      caller.callServerEndpoint<_i7.DeviceFeatureName?>(
        'deviceFeatureName',
        'getByName',
        {'name': name},
      );

  _i2.Future<List<_i7.DeviceFeatureName>> getByFeatureType(
    _i8.DeviceFeatureType featureType,
  ) => caller.callServerEndpoint<List<_i7.DeviceFeatureName>>(
    'deviceFeatureName',
    'getByFeatureType',
    {'featureType': featureType},
  );
}

/// 配對流程對應 device_paired.md
/// - 路徑 A/B：requestPairingToken（前端取得 Token）→ activateDevice（設備連網後激活）
/// - 路徑 C（掃碼/直接）：provision（前端一次完成，取得憑證傳給設備）
/// {@category Endpoint}
class EndpointDeviceProvision extends EndpointAuthenticated {
  EndpointDeviceProvision(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'deviceProvision';

  /// 【授權階段】前端請求配對：用戶 A 想綁定設備 B
  /// 回傳臨時 Pairing Token，供前端經 BLE/Wi-Fi AP 傳給設備
  _i2.Future<String?> requestPairingToken(
    String sn,
    String modelName,
  ) => caller.callServerEndpoint<String?>(
    'deviceProvision',
    'requestPairingToken',
    {
      'sn': sn,
      'modelName': modelName,
    },
  );

  /// 【綁定階段】設備連網後向後端報到
  /// 設備攜帶 SN + Token，後端驗證後完成綁定並回傳永久 Secret Key（JSON）
  /// 回傳格式：{"deviceSecret":"...","mqttHost":"...","mqttPort":8884,"clientId":"..."}
  _i2.Future<String?> activateDevice(
    String sn,
    String token,
  ) => caller.callServerEndpoint<String?>(
    'deviceProvision',
    'activateDevice',
    {
      'sn': sn,
      'token': token,
    },
  );

  /// 【直接配對】前端一次完成（如掃碼後設備已上線）
  /// 建立設備並回傳 MQTT 憑證，供 App 經 Wi-Fi AP 傳給設備
  /// 若設備已註冊且綁定他人，則拋出例外；同使用者可更新（重新配對）
  _i2.Future<_i5.Device?> provision(
    String sn,
    String modelName, {
    int? parentDeviceId,
  }) => caller.callServerEndpoint<_i5.Device?>(
    'deviceProvision',
    'provision',
    {
      'sn': sn,
      'modelName': modelName,
      'parentDeviceId': parentDeviceId,
    },
  );

  /// 取得已配對設備的 MQTT 憑證（供 App 經 Wi-Fi AP 傳給設備）
  /// 回傳 JSON：{"deviceSecret":"...","mqttHost":"...","mqttPort":8884,"clientId":"..."}
  _i2.Future<String?> getDeviceCredentials(String sn) =>
      caller.callServerEndpoint<String?>(
        'deviceProvision',
        'getDeviceCredentials',
        {'sn': sn},
      );

  @override
  _i2.Future<void> checkScopes() => caller.callServerEndpoint<void>(
    'deviceProvision',
    'checkScopes',
    {},
  );

  @override
  _i2.Future<_i1.UuidValue?> getAuthUserId() =>
      caller.callServerEndpoint<_i1.UuidValue?>(
        'deviceProvision',
        'getAuthUserId',
        {},
      );
}

/// 檔案管理：上傳、刪除
/// {@category Endpoint}
class EndpointFile extends EndpointAuthenticated {
  EndpointFile(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'file';

  /// 建立上傳：先建立 StoredFile 紀錄，回傳供 Client 呼叫 getUploadDescriptionForFile 取得上傳描述
  _i2.Future<_i9.StoredFile?> createUpload({
    required int? roomId,
    required String filename,
    required String contentType,
  }) => caller.callServerEndpoint<_i9.StoredFile?>(
    'file',
    'createUpload',
    {
      'roomId': roomId,
      'filename': filename,
      'contentType': contentType,
    },
  );

  /// 取得檔案上傳描述（Client 上傳前呼叫）
  _i2.Future<String?> getUploadDescriptionForFile(int fileId) =>
      caller.callServerEndpoint<String?>(
        'file',
        'getUploadDescriptionForFile',
        {'fileId': fileId},
      );

  /// 驗證上傳完成，回傳 StoredFile
  _i2.Future<_i9.StoredFile?> verifyUpload(int fileId) =>
      caller.callServerEndpoint<_i9.StoredFile?>(
        'file',
        'verifyUpload',
        {'fileId': fileId},
      );

  /// 刪除檔案
  _i2.Future<bool> deleteFile(int fileId) => caller.callServerEndpoint<bool>(
    'file',
    'deleteFile',
    {'fileId': fileId},
  );

  /// 取得檔案公開 URL（僅房內檔案需驗證成員）
  _i2.Future<String?> getFileUrl(int fileId) =>
      caller.callServerEndpoint<String?>(
        'file',
        'getFileUrl',
        {'fileId': fileId},
      );

  @override
  _i2.Future<void> checkScopes() => caller.callServerEndpoint<void>(
    'file',
    'checkScopes',
    {},
  );

  @override
  _i2.Future<_i1.UuidValue?> getAuthUserId() =>
      caller.callServerEndpoint<_i1.UuidValue?>(
        'file',
        'getAuthUserId',
        {},
      );
}

/// {@category Endpoint}
class EndpointGeminiAi extends EndpointAuthenticated {
  EndpointGeminiAi(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'geminiAi';

  _i2.Future<_i10.GeminiAiModel?> generateGeminiText(String ingredients) =>
      caller.callServerEndpoint<_i10.GeminiAiModel?>(
        'geminiAi',
        'generateGeminiText',
        {'ingredients': ingredients},
      );

  /// 獲取當前使用者的所有 AI 對話紀錄
  _i2.Future<List<_i10.GeminiAiModel>?> getGeminiTileText() =>
      caller.callServerEndpoint<List<_i10.GeminiAiModel>?>(
        'geminiAi',
        'getGeminiTileText',
        {},
      );

  @override
  _i2.Future<void> checkScopes() => caller.callServerEndpoint<void>(
    'geminiAi',
    'checkScopes',
    {},
  );

  @override
  _i2.Future<_i1.UuidValue?> getAuthUserId() =>
      caller.callServerEndpoint<_i1.UuidValue?>(
        'geminiAi',
        'getAuthUserId',
        {},
      );
}

/// {@category Endpoint}
class EndpointGroup extends _i1.EndpointRef {
  EndpointGroup(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'group';

  _i2.Future<_i11.Group?> createGroup(_i11.Group group) =>
      caller.callServerEndpoint<_i11.Group?>(
        'group',
        'createGroup',
        {'group': group},
      );

  _i2.Future<_i12.Area?> createArea(_i12.Area area) =>
      caller.callServerEndpoint<_i12.Area?>(
        'group',
        'createArea',
        {'area': area},
      );

  _i2.Future<_i12.Area?> updateArea(_i12.Area area) =>
      caller.callServerEndpoint<_i12.Area?>(
        'group',
        'updateArea',
        {'area': area},
      );

  _i2.Future<_i12.Area?> deleteArea(_i12.Area area) =>
      caller.callServerEndpoint<_i12.Area?>(
        'group',
        'deleteArea',
        {'area': area},
      );

  _i2.Future<bool?> deleteGroup(int groupId) =>
      caller.callServerEndpoint<bool?>(
        'group',
        'deleteGroup',
        {'groupId': groupId},
      );

  _i2.Future<_i11.Group?> updateGroup(_i11.Group group) =>
      caller.callServerEndpoint<_i11.Group?>(
        'group',
        'updateGroup',
        {'group': group},
      );

  _i2.Future<List<_i11.Group>?> getGroupsV2() =>
      caller.callServerEndpoint<List<_i11.Group>?>(
        'group',
        'getGroupsV2',
        {},
      );
}

/// {@category Endpoint}
class EndpointGroupMember extends EndpointAuthenticated {
  EndpointGroupMember(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'groupMember';

  _i2.Future<List<_i13.GroupMember>?> getMembersByGroup(int groupId) =>
      caller.callServerEndpoint<List<_i13.GroupMember>?>(
        'groupMember',
        'getMembersByGroup',
        {'groupId': groupId},
      );

  _i2.Future<_i13.GroupMember?> updateMemberRole(
    int memberId,
    String newRole,
  ) => caller.callServerEndpoint<_i13.GroupMember?>(
    'groupMember',
    'updateMemberRole',
    {
      'memberId': memberId,
      'newRole': newRole,
    },
  );

  _i2.Future<void> removeMember(int memberId) =>
      caller.callServerEndpoint<void>(
        'groupMember',
        'removeMember',
        {'memberId': memberId},
      );

  @override
  _i2.Future<void> checkScopes() => caller.callServerEndpoint<void>(
    'groupMember',
    'checkScopes',
    {},
  );

  @override
  _i2.Future<_i1.UuidValue?> getAuthUserId() =>
      caller.callServerEndpoint<_i1.UuidValue?>(
        'groupMember',
        'getAuthUserId',
        {},
      );
}

/// {@category Endpoint}
class EndpointInvitation extends EndpointAuthenticated {
  EndpointInvitation(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'invitation';

  _i2.Future<String?> createInvitation(
    int groupId,
    String role,
  ) => caller.callServerEndpoint<String?>(
    'invitation',
    'createInvitation',
    {
      'groupId': groupId,
      'role': role,
    },
  );

  _i2.Future<_i11.Group?> redeemInvitation(String token) =>
      caller.callServerEndpoint<_i11.Group?>(
        'invitation',
        'redeemInvitation',
        {'token': token},
      );

  @override
  _i2.Future<void> checkScopes() => caller.callServerEndpoint<void>(
    'invitation',
    'checkScopes',
    {},
  );

  @override
  _i2.Future<_i1.UuidValue?> getAuthUserId() =>
      caller.callServerEndpoint<_i1.UuidValue?>(
        'invitation',
        'getAuthUserId',
        {},
      );
}

/// {@category Endpoint}
class EndpointSMTP extends _i1.EndpointRef {
  EndpointSMTP(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'sMTP';
}

/// {@category Endpoint}
class EndpointData extends _i1.EndpointRef {
  EndpointData(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'data';

  _i2.Future<List<_i14.DataFeature>?> getDataRange(
    String deviceSn,
    String? startTime,
    String? endTime,
  ) => caller.callServerEndpoint<List<_i14.DataFeature>?>(
    'data',
    'getDataRange',
    {
      'deviceSn': deviceSn,
      'startTime': startTime,
      'endTime': endTime,
    },
  );

  _i2.Future<List<_i14.DataFeature>?> getDataHours(
    String deviceSn,
    int? hours,
  ) => caller.callServerEndpoint<List<_i14.DataFeature>?>(
    'data',
    'getDataHours',
    {
      'deviceSn': deviceSn,
      'hours': hours,
    },
  );
}

/// {@category Endpoint}
class EndpointAdminProduct extends EndpointAuthenticated {
  EndpointAdminProduct(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'adminProduct';

  _i2.Future<_i15.Product?> createProduct(_i15.Product product) =>
      caller.callServerEndpoint<_i15.Product?>(
        'adminProduct',
        'createProduct',
        {'product': product},
      );

  _i2.Future<_i15.Product?> addFeatureToProduct(
    int productId,
    String featureName,
  ) => caller.callServerEndpoint<_i15.Product?>(
    'adminProduct',
    'addFeatureToProduct',
    {
      'productId': productId,
      'featureName': featureName,
    },
  );

  _i2.Future<_i15.Product?> removeFeatureFromProduct(
    _i15.Product product,
    String featureName,
  ) => caller.callServerEndpoint<_i15.Product?>(
    'adminProduct',
    'removeFeatureFromProduct',
    {
      'product': product,
      'featureName': featureName,
    },
  );

  _i2.Future<_i15.Product?> getProductById(int id) =>
      caller.callServerEndpoint<_i15.Product?>(
        'adminProduct',
        'getProductById',
        {'id': id},
      );

  _i2.Future<_i15.Product?> getProductByName(String name) =>
      caller.callServerEndpoint<_i15.Product?>(
        'adminProduct',
        'getProductByName',
        {'name': name},
      );

  _i2.Future<List<_i15.Product>> getAllProducts() =>
      caller.callServerEndpoint<List<_i15.Product>>(
        'adminProduct',
        'getAllProducts',
        {},
      );

  _i2.Future<List<_i15.Product>> getProductsByIsUsed(bool isUsed) =>
      caller.callServerEndpoint<List<_i15.Product>>(
        'adminProduct',
        'getProductsByIsUsed',
        {'isUsed': isUsed},
      );

  _i2.Future<_i15.Product?> updateProduct(_i15.Product product) =>
      caller.callServerEndpoint<_i15.Product?>(
        'adminProduct',
        'updateProduct',
        {'product': product},
      );

  _i2.Future<_i15.Product?> deleteProduct(int id) =>
      caller.callServerEndpoint<_i15.Product?>(
        'adminProduct',
        'deleteProduct',
        {'id': id},
      );

  @override
  _i2.Future<void> checkScopes() => caller.callServerEndpoint<void>(
    'adminProduct',
    'checkScopes',
    {},
  );

  @override
  _i2.Future<_i1.UuidValue?> getAuthUserId() =>
      caller.callServerEndpoint<_i1.UuidValue?>(
        'adminProduct',
        'getAuthUserId',
        {},
      );
}

/// {@category Endpoint}
class EndpointRule extends EndpointAuthenticated {
  EndpointRule(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'rule';

  _i2.Future<List<_i16.AutomationRule>> getRules() =>
      caller.callServerEndpoint<List<_i16.AutomationRule>>(
        'rule',
        'getRules',
        {},
      );

  /// 取得當前使用者的所有規則
  _i2.Future<List<_i16.AutomationRule>> getMyRules() =>
      caller.callServerEndpoint<List<_i16.AutomationRule>>(
        'rule',
        'getMyRules',
        {},
      );

  /// 新增規則：先插入子模型，再插入主規則
  _i2.Future<_i16.AutomationRule> createRule(_i16.AutomationRule rule) =>
      caller.callServerEndpoint<_i16.AutomationRule>(
        'rule',
        'createRule',
        {'rule': rule},
      );

  /// 更新規則：先更新/插入子模型，再更新主表
  _i2.Future<_i16.AutomationRule> updateRule(_i16.AutomationRule rule) =>
      caller.callServerEndpoint<_i16.AutomationRule>(
        'rule',
        'updateRule',
        {'rule': rule},
      );

  /// 刪除規則
  _i2.Future<void> deleteRule(int ruleId) => caller.callServerEndpoint<void>(
    'rule',
    'deleteRule',
    {'ruleId': ruleId},
  );

  /// 切換規則啟用狀態
  _i2.Future<_i16.AutomationRule> toggleRule(
    int ruleId,
    bool enabled,
  ) => caller.callServerEndpoint<_i16.AutomationRule>(
    'rule',
    'toggleRule',
    {
      'ruleId': ruleId,
      'enabled': enabled,
    },
  );

  @override
  _i2.Future<void> checkScopes() => caller.callServerEndpoint<void>(
    'rule',
    'checkScopes',
    {},
  );

  @override
  _i2.Future<_i1.UuidValue?> getAuthUserId() =>
      caller.callServerEndpoint<_i1.UuidValue?>(
        'rule',
        'getAuthUserId',
        {},
      );
}

/// {@category Endpoint}
class EndpointSubscription extends _i1.EndpointRef {
  EndpointSubscription(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'subscription';

  _i2.Future<Map<String, dynamic>?> getBillingSummary() =>
      caller.callServerEndpoint<Map<String, dynamic>?>(
        'subscription',
        'getBillingSummary',
        {},
      );
}

/// 串流房間：需密鑰加入、開設者可踢人、退出後無法收訊
/// {@category Endpoint}
class EndpointStreamRoom extends EndpointAuthenticated {
  EndpointStreamRoom(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'streamRoom';

  /// 開設房間，回傳房間與密鑰
  _i2.Future<_i17.StreamRoom?> create(String? name) =>
      caller.callServerEndpoint<_i17.StreamRoom?>(
        'streamRoom',
        'create',
        {'name': name},
      );

  /// 攜帶密鑰加入房間
  _i2.Future<bool> join(
    int roomId,
    String secretKey,
  ) => caller.callServerEndpoint<bool>(
    'streamRoom',
    'join',
    {
      'roomId': roomId,
      'secretKey': secretKey,
    },
  );

  /// 退出房間
  _i2.Future<bool> leave(int roomId) => caller.callServerEndpoint<bool>(
    'streamRoom',
    'leave',
    {'roomId': roomId},
  );

  /// 開設者踢除成員
  _i2.Future<bool> kickMember(
    int roomId,
    String targetMemberId,
  ) => caller.callServerEndpoint<bool>(
    'streamRoom',
    'kickMember',
    {
      'roomId': roomId,
      'targetMemberId': targetMemberId,
    },
  );

  /// 發送訊息（需為房內成員，可附加圖片 fileId）
  _i2.Future<_i18.StreamRoomMessage?> sendMessage(
    int roomId,
    String content, {
    int? fileId,
  }) => caller.callServerEndpoint<_i18.StreamRoomMessage?>(
    'streamRoom',
    'sendMessage',
    {
      'roomId': roomId,
      'content': content,
      'fileId': fileId,
    },
  );

  /// 即時串流：僅房內 active 成員可訂閱
  _i2.Stream<_i18.StreamRoomMessage> watchRoomMessages(int roomId) =>
      caller.callStreamingServerEndpoint<
        _i2.Stream<_i18.StreamRoomMessage>,
        _i18.StreamRoomMessage
      >(
        'streamRoom',
        'watchRoomMessages',
        {'roomId': roomId},
        {},
      );

  /// 使用者串流：登入後訂閱，接收即時 telemetry + 每 20 秒 heartbeat
  _i2.Stream<_i19.UserStreamEvent> watchMyStream() =>
      caller.callStreamingServerEndpoint<
        _i2.Stream<_i19.UserStreamEvent>,
        _i19.UserStreamEvent
      >(
        'streamRoom',
        'watchMyStream',
        {},
        {},
      );

  /// 房間歷史紀錄（分頁）
  _i2.Future<List<_i18.StreamRoomMessage>> getRoomHistory(
    int roomId, {
    required int limit,
    required int offset,
  }) => caller.callServerEndpoint<List<_i18.StreamRoomMessage>>(
    'streamRoom',
    'getRoomHistory',
    {
      'roomId': roomId,
      'limit': limit,
      'offset': offset,
    },
  );

  @override
  _i2.Future<void> checkScopes() => caller.callServerEndpoint<void>(
    'streamRoom',
    'checkScopes',
    {},
  );

  @override
  _i2.Future<_i1.UuidValue?> getAuthUserId() =>
      caller.callServerEndpoint<_i1.UuidValue?>(
        'streamRoom',
        'getAuthUserId',
        {},
      );
}

/// {@category Endpoint}
class EndpointTest extends _i1.EndpointRef {
  EndpointTest(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'test';

  _i2.Future<String> getTest() => caller.callServerEndpoint<String>(
    'test',
    'getTest',
    {},
  );

  _i2.Future<void> setTest() => caller.callServerEndpoint<void>(
    'test',
    'setTest',
    {},
  );
}

/// {@category Endpoint}
class EndpointUserProfileEdit extends _i4.EndpointUserProfileEditBase {
  EndpointUserProfileEdit(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'userProfileEdit';

  _i2.Future<_i4.UserProfile?> findById(_i1.UuidValue authUserId) =>
      caller.callServerEndpoint<_i4.UserProfile?>(
        'userProfileEdit',
        'findById',
        {'authUserId': authUserId},
      );

  _i2.Future<_i4.UserProfile?> update(_i4.UserProfile userProfile) =>
      caller.callServerEndpoint<_i4.UserProfile?>(
        'userProfileEdit',
        'update',
        {'userProfile': userProfile},
      );

  _i2.Future<bool> delete() => caller.callServerEndpoint<bool>(
    'userProfileEdit',
    'delete',
    {},
  );

  /// Removes the user's uploaded image, setting it to null.
  ///
  /// The client should handle displaying a placeholder for users without images.
  @override
  _i2.Future<_i4.UserProfileModel> removeUserImage() =>
      caller.callServerEndpoint<_i4.UserProfileModel>(
        'userProfileEdit',
        'removeUserImage',
        {},
      );

  /// Sets a new user image for the signed in user.
  @override
  _i2.Future<_i4.UserProfileModel> setUserImage(_i20.ByteData image) =>
      caller.callServerEndpoint<_i4.UserProfileModel>(
        'userProfileEdit',
        'setUserImage',
        {'image': image},
      );

  /// Changes the name of a user.
  @override
  _i2.Future<_i4.UserProfileModel> changeUserName(String? userName) =>
      caller.callServerEndpoint<_i4.UserProfileModel>(
        'userProfileEdit',
        'changeUserName',
        {'userName': userName},
      );

  /// Changes the full name of a user.
  @override
  _i2.Future<_i4.UserProfileModel> changeFullName(String? fullName) =>
      caller.callServerEndpoint<_i4.UserProfileModel>(
        'userProfileEdit',
        'changeFullName',
        {'fullName': fullName},
      );

  /// Returns the user profile of the current user.
  @override
  _i2.Future<_i4.UserProfileModel> get() =>
      caller.callServerEndpoint<_i4.UserProfileModel>(
        'userProfileEdit',
        'get',
        {},
      );
}

class Modules {
  Modules(Client client) {
    serverpod_auth_idp = _i3.Caller(client);
    serverpod_auth_core = _i4.Caller(client);
  }

  late final _i3.Caller serverpod_auth_idp;

  late final _i4.Caller serverpod_auth_core;
}

class Client extends _i1.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    @Deprecated(
      'Use authKeyProvider instead. This will be removed in future releases.',
    )
    super.authenticationKeyManager,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _i1.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_i1.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
  }) : super(
         host,
         _i21.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
       ) {
    emailIdp = EndpointEmailIdp(this);
    googleIdp = EndpointGoogleIdp(this);
    jwtRefresh = EndpointJwtRefresh(this);
    deviceControl = EndpointDeviceControl(this);
    device = EndpointDevice(this);
    deviceFeatureName = EndpointDeviceFeatureName(this);
    deviceProvision = EndpointDeviceProvision(this);
    file = EndpointFile(this);
    geminiAi = EndpointGeminiAi(this);
    group = EndpointGroup(this);
    groupMember = EndpointGroupMember(this);
    invitation = EndpointInvitation(this);
    sMTP = EndpointSMTP(this);
    data = EndpointData(this);
    adminProduct = EndpointAdminProduct(this);
    rule = EndpointRule(this);
    subscription = EndpointSubscription(this);
    streamRoom = EndpointStreamRoom(this);
    test = EndpointTest(this);
    userProfileEdit = EndpointUserProfileEdit(this);
    modules = Modules(this);
  }

  late final EndpointEmailIdp emailIdp;

  late final EndpointGoogleIdp googleIdp;

  late final EndpointJwtRefresh jwtRefresh;

  late final EndpointDeviceControl deviceControl;

  late final EndpointDevice device;

  late final EndpointDeviceFeatureName deviceFeatureName;

  late final EndpointDeviceProvision deviceProvision;

  late final EndpointFile file;

  late final EndpointGeminiAi geminiAi;

  late final EndpointGroup group;

  late final EndpointGroupMember groupMember;

  late final EndpointInvitation invitation;

  late final EndpointSMTP sMTP;

  late final EndpointData data;

  late final EndpointAdminProduct adminProduct;

  late final EndpointRule rule;

  late final EndpointSubscription subscription;

  late final EndpointStreamRoom streamRoom;

  late final EndpointTest test;

  late final EndpointUserProfileEdit userProfileEdit;

  late final Modules modules;

  @override
  Map<String, _i1.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'googleIdp': googleIdp,
    'jwtRefresh': jwtRefresh,
    'deviceControl': deviceControl,
    'device': device,
    'deviceFeatureName': deviceFeatureName,
    'deviceProvision': deviceProvision,
    'file': file,
    'geminiAi': geminiAi,
    'group': group,
    'groupMember': groupMember,
    'invitation': invitation,
    'sMTP': sMTP,
    'data': data,
    'adminProduct': adminProduct,
    'rule': rule,
    'subscription': subscription,
    'streamRoom': streamRoom,
    'test': test,
    'userProfileEdit': userProfileEdit,
  };

  @override
  Map<String, _i1.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}

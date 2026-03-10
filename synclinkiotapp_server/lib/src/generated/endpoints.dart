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
import 'package:serverpod/serverpod.dart' as _i1;
import '../auth/email_idp_endpoint.dart' as _i2;
import '../auth/google_idp_endpoint.dart' as _i3;
import '../auth/jwt_refresh_endpoint.dart' as _i4;
import '../device/device_control_endpoint.dart' as _i5;
import '../device/device_endpoint.dart' as _i6;
import '../device/device_feature_name_endpoint.dart' as _i7;
import '../device/device_provision_endpoint.dart' as _i8;
import '../file/file_endpoint.dart' as _i9;
import '../gemini/gemini_ai_endpoint.dart' as _i10;
import '../group/group_endpoint.dart' as _i11;
import '../group/group_member_endpoint.dart' as _i12;
import '../group/invitation_endpoint.dart' as _i13;
import '../helper/smtp_endpoint.dart' as _i14;
import '../iot/data_endpoint.dart' as _i15;
import '../products/admin_product_endpoint.dart' as _i16;
import '../rule/rule_endpoint.dart' as _i17;
import '../saas/subscription_plan_endpoint.dart' as _i18;
import '../stream_room/stream_room_endpoint.dart' as _i19;
import '../test_model/test_endpoint.dart' as _i20;
import '../user/user_profile_endpoint.dart' as _i21;
import 'package:synclinkiotapp_server/src/generated/models/device/device.dart'
    as _i22;
import 'package:synclinkiotapp_server/src/generated/models/device/device_feature.dart'
    as _i23;
import 'package:synclinkiotapp_server/src/generated/models/device/device_deature_type.dart'
    as _i24;
import 'package:synclinkiotapp_server/src/generated/models/group.dart' as _i25;
import 'package:synclinkiotapp_server/src/generated/models/area.dart' as _i26;
import 'package:synclinkiotapp_server/src/generated/models/product/product.dart'
    as _i27;
import 'package:synclinkiotapp_server/src/generated/models/rule/rule_model.dart'
    as _i28;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _i29;
import 'dart:typed_data' as _i30;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _i31;
import 'package:synclinkiotapp_server/src/generated/future_calls.dart' as _i32;
export 'future_calls.dart' show ServerpodFutureCallsGetter;

class Endpoints extends _i1.EndpointDispatch {
  @override
  void initializeEndpoints(_i1.Server server) {
    var endpoints = <String, _i1.Endpoint>{
      'emailIdp': _i2.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'googleIdp': _i3.GoogleIdpEndpoint()
        ..initialize(
          server,
          'googleIdp',
          null,
        ),
      'jwtRefresh': _i4.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'deviceControl': _i5.DeviceControlEndpoint()
        ..initialize(
          server,
          'deviceControl',
          null,
        ),
      'device': _i6.DeviceEndpoint()
        ..initialize(
          server,
          'device',
          null,
        ),
      'deviceFeatureName': _i7.DeviceFeatureNameEndpoint()
        ..initialize(
          server,
          'deviceFeatureName',
          null,
        ),
      'deviceProvision': _i8.DeviceProvisionEndpoint()
        ..initialize(
          server,
          'deviceProvision',
          null,
        ),
      'file': _i9.FileEndpoint()
        ..initialize(
          server,
          'file',
          null,
        ),
      'geminiAi': _i10.GeminiAiEndpoint()
        ..initialize(
          server,
          'geminiAi',
          null,
        ),
      'group': _i11.GroupEndpoint()
        ..initialize(
          server,
          'group',
          null,
        ),
      'groupMember': _i12.GroupMemberEndpoint()
        ..initialize(
          server,
          'groupMember',
          null,
        ),
      'invitation': _i13.InvitationEndpoint()
        ..initialize(
          server,
          'invitation',
          null,
        ),
      'sMTP': _i14.SMTPEndpoint()
        ..initialize(
          server,
          'sMTP',
          null,
        ),
      'data': _i15.DataEndpoint()
        ..initialize(
          server,
          'data',
          null,
        ),
      'adminProduct': _i16.AdminProductEndpoint()
        ..initialize(
          server,
          'adminProduct',
          null,
        ),
      'rule': _i17.RuleEndpoint()
        ..initialize(
          server,
          'rule',
          null,
        ),
      'subscription': _i18.SubscriptionEndpoint()
        ..initialize(
          server,
          'subscription',
          null,
        ),
      'streamRoom': _i19.StreamRoomEndpoint()
        ..initialize(
          server,
          'streamRoom',
          null,
        ),
      'test': _i20.TestEndpoint()
        ..initialize(
          server,
          'test',
          null,
        ),
      'userProfileEdit': _i21.UserProfileEditEndpoint()
        ..initialize(
          server,
          'userProfileEdit',
          null,
        ),
    };
    connectors['emailIdp'] = _i1.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'login': _i1.MethodConnector(
          name: 'login',
          params: {
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'password': _i1.ParameterDescription(
              name: 'password',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint).login(
                session,
                email: params['email'],
                password: params['password'],
              ),
        ),
        'startRegistration': _i1.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _i1.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _i1.ParameterDescription(
              name: 'accountRequestId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _i1.ParameterDescription(
              name: 'verificationCode',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _i1.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _i1.ParameterDescription(
              name: 'registrationToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'password': _i1.ParameterDescription(
              name: 'password',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _i1.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _i1.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _i1.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _i1.ParameterDescription(
              name: 'verificationCode',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _i1.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _i1.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'newPassword': _i1.ParameterDescription(
              name: 'newPassword',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _i2.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
      },
    );
    connectors['googleIdp'] = _i1.EndpointConnector(
      name: 'googleIdp',
      endpoint: endpoints['googleIdp']!,
      methodConnectors: {
        'login': _i1.MethodConnector(
          name: 'login',
          params: {
            'accessToken': _i1.ParameterDescription(
              name: 'accessToken',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'idToken': _i1.ParameterDescription(
              name: 'idToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['googleIdp'] as _i3.GoogleIdpEndpoint).login(
                    session,
                    accessToken: params['accessToken'],
                    idToken: params['idToken'],
                  ),
        ),
      },
    );
    connectors['jwtRefresh'] = _i1.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _i1.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _i1.ParameterDescription(
              name: 'refreshToken',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['jwtRefresh'] as _i4.JwtRefreshEndpoint)
                  .refreshAccessToken(
                    session,
                    refreshToken: params['refreshToken'],
                  ),
        ),
      },
    );
    connectors['deviceControl'] = _i1.EndpointConnector(
      name: 'deviceControl',
      endpoint: endpoints['deviceControl']!,
      methodConnectors: {
        'getDeviceControl': _i1.MethodConnector(
          name: 'getDeviceControl',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['deviceControl'] as _i5.DeviceControlEndpoint)
                      .getDeviceControl(session),
        ),
        'sendDeviceOp': _i1.MethodConnector(
          name: 'sendDeviceOp',
          params: {
            'sn': _i1.ParameterDescription(
              name: 'sn',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'target': _i1.ParameterDescription(
              name: 'target',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'payloadJson': _i1.ParameterDescription(
              name: 'payloadJson',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['deviceControl'] as _i5.DeviceControlEndpoint)
                      .sendDeviceOp(
                        session,
                        sn: params['sn'],
                        target: params['target'],
                        payloadJson: params['payloadJson'],
                      ),
        ),
        'checkScopes': _i1.MethodConnector(
          name: 'checkScopes',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['deviceControl'] as _i5.DeviceControlEndpoint)
                      .checkScopes(session),
        ),
        'getAuthUserId': _i1.MethodConnector(
          name: 'getAuthUserId',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['deviceControl'] as _i5.DeviceControlEndpoint)
                      .getAuthUserId(session),
        ),
      },
    );
    connectors['device'] = _i1.EndpointConnector(
      name: 'device',
      endpoint: endpoints['device']!,
      methodConnectors: {
        'create': _i1.MethodConnector(
          name: 'create',
          params: {
            'device': _i1.ParameterDescription(
              name: 'device',
              type: _i1.getType<_i22.Device>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['device'] as _i6.DeviceEndpoint).create(
                session,
                params['device'],
              ),
        ),
        'update': _i1.MethodConnector(
          name: 'update',
          params: {
            'device': _i1.ParameterDescription(
              name: 'device',
              type: _i1.getType<_i22.Device>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['device'] as _i6.DeviceEndpoint).update(
                session,
                params['device'],
              ),
        ),
        'delete': _i1.MethodConnector(
          name: 'delete',
          params: {
            'deviceId': _i1.ParameterDescription(
              name: 'deviceId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['device'] as _i6.DeviceEndpoint).delete(
                session,
                params['deviceId'],
              ),
        ),
        'getMyDevices': _i1.MethodConnector(
          name: 'getMyDevices',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['device'] as _i6.DeviceEndpoint)
                  .getMyDevices(session),
        ),
        'getMyServicePointsWithTelemetry': _i1.MethodConnector(
          name: 'getMyServicePointsWithTelemetry',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['device'] as _i6.DeviceEndpoint)
                  .getMyServicePointsWithTelemetry(session),
        ),
        'getMyServicePointsWithTelemetryByID': _i1.MethodConnector(
          name: 'getMyServicePointsWithTelemetryByID',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['device'] as _i6.DeviceEndpoint)
                  .getMyServicePointsWithTelemetryByID(
                    session,
                    params['id'],
                  ),
        ),
        'getByProduct': _i1.MethodConnector(
          name: 'getByProduct',
          params: {
            'productId': _i1.ParameterDescription(
              name: 'productId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['device'] as _i6.DeviceEndpoint).getByProduct(
                    session,
                    params['productId'],
                  ),
        ),
        'checkScopes': _i1.MethodConnector(
          name: 'checkScopes',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['device'] as _i6.DeviceEndpoint)
                  .checkScopes(session),
        ),
        'getAuthUserId': _i1.MethodConnector(
          name: 'getAuthUserId',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['device'] as _i6.DeviceEndpoint)
                  .getAuthUserId(session),
        ),
        'watchTelemetry': _i1.MethodStreamConnector(
          name: 'watchTelemetry',
          params: {},
          streamParams: {},
          returnType: _i1.MethodStreamReturnType.streamType,
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['device'] as _i6.DeviceEndpoint).watchTelemetry(
                session,
              ),
        ),
      },
    );
    connectors['deviceFeatureName'] = _i1.EndpointConnector(
      name: 'deviceFeatureName',
      endpoint: endpoints['deviceFeatureName']!,
      methodConnectors: {
        'create': _i1.MethodConnector(
          name: 'create',
          params: {
            'featureName': _i1.ParameterDescription(
              name: 'featureName',
              type: _i1.getType<_i23.DeviceFeatureName>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['deviceFeatureName']
                          as _i7.DeviceFeatureNameEndpoint)
                      .create(
                        session,
                        params['featureName'],
                      ),
        ),
        'update': _i1.MethodConnector(
          name: 'update',
          params: {
            'featureName': _i1.ParameterDescription(
              name: 'featureName',
              type: _i1.getType<_i23.DeviceFeatureName>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['deviceFeatureName']
                          as _i7.DeviceFeatureNameEndpoint)
                      .update(
                        session,
                        params['featureName'],
                      ),
        ),
        'delete': _i1.MethodConnector(
          name: 'delete',
          params: {
            'featureName': _i1.ParameterDescription(
              name: 'featureName',
              type: _i1.getType<_i23.DeviceFeatureName>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['deviceFeatureName']
                          as _i7.DeviceFeatureNameEndpoint)
                      .delete(
                        session,
                        params['featureName'],
                      ),
        ),
        'getAll': _i1.MethodConnector(
          name: 'getAll',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['deviceFeatureName']
                          as _i7.DeviceFeatureNameEndpoint)
                      .getAll(session),
        ),
        'getById': _i1.MethodConnector(
          name: 'getById',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['deviceFeatureName']
                          as _i7.DeviceFeatureNameEndpoint)
                      .getById(
                        session,
                        params['id'],
                      ),
        ),
        'getByName': _i1.MethodConnector(
          name: 'getByName',
          params: {
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['deviceFeatureName']
                          as _i7.DeviceFeatureNameEndpoint)
                      .getByName(
                        session,
                        params['name'],
                      ),
        ),
        'getByFeatureType': _i1.MethodConnector(
          name: 'getByFeatureType',
          params: {
            'featureType': _i1.ParameterDescription(
              name: 'featureType',
              type: _i1.getType<_i24.DeviceFeatureType>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['deviceFeatureName']
                          as _i7.DeviceFeatureNameEndpoint)
                      .getByFeatureType(
                        session,
                        params['featureType'],
                      ),
        ),
      },
    );
    connectors['deviceProvision'] = _i1.EndpointConnector(
      name: 'deviceProvision',
      endpoint: endpoints['deviceProvision']!,
      methodConnectors: {
        'requestPairingToken': _i1.MethodConnector(
          name: 'requestPairingToken',
          params: {
            'sn': _i1.ParameterDescription(
              name: 'sn',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'modelName': _i1.ParameterDescription(
              name: 'modelName',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['deviceProvision'] as _i8.DeviceProvisionEndpoint)
                      .requestPairingToken(
                        session,
                        params['sn'],
                        params['modelName'],
                      ),
        ),
        'activateDevice': _i1.MethodConnector(
          name: 'activateDevice',
          params: {
            'sn': _i1.ParameterDescription(
              name: 'sn',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'token': _i1.ParameterDescription(
              name: 'token',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['deviceProvision'] as _i8.DeviceProvisionEndpoint)
                      .activateDevice(
                        session,
                        params['sn'],
                        params['token'],
                      ),
        ),
        'provision': _i1.MethodConnector(
          name: 'provision',
          params: {
            'sn': _i1.ParameterDescription(
              name: 'sn',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'modelName': _i1.ParameterDescription(
              name: 'modelName',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'parentDeviceId': _i1.ParameterDescription(
              name: 'parentDeviceId',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['deviceProvision'] as _i8.DeviceProvisionEndpoint)
                      .provision(
                        session,
                        params['sn'],
                        params['modelName'],
                        parentDeviceId: params['parentDeviceId'],
                      ),
        ),
        'getDeviceCredentials': _i1.MethodConnector(
          name: 'getDeviceCredentials',
          params: {
            'sn': _i1.ParameterDescription(
              name: 'sn',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['deviceProvision'] as _i8.DeviceProvisionEndpoint)
                      .getDeviceCredentials(
                        session,
                        params['sn'],
                      ),
        ),
        'checkScopes': _i1.MethodConnector(
          name: 'checkScopes',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['deviceProvision'] as _i8.DeviceProvisionEndpoint)
                      .checkScopes(session),
        ),
        'getAuthUserId': _i1.MethodConnector(
          name: 'getAuthUserId',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['deviceProvision'] as _i8.DeviceProvisionEndpoint)
                      .getAuthUserId(session),
        ),
      },
    );
    connectors['file'] = _i1.EndpointConnector(
      name: 'file',
      endpoint: endpoints['file']!,
      methodConnectors: {
        'createUpload': _i1.MethodConnector(
          name: 'createUpload',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
            'filename': _i1.ParameterDescription(
              name: 'filename',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'contentType': _i1.ParameterDescription(
              name: 'contentType',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['file'] as _i9.FileEndpoint).createUpload(
                session,
                roomId: params['roomId'],
                filename: params['filename'],
                contentType: params['contentType'],
              ),
        ),
        'getUploadDescriptionForFile': _i1.MethodConnector(
          name: 'getUploadDescriptionForFile',
          params: {
            'fileId': _i1.ParameterDescription(
              name: 'fileId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['file'] as _i9.FileEndpoint)
                  .getUploadDescriptionForFile(
                    session,
                    params['fileId'],
                  ),
        ),
        'verifyUpload': _i1.MethodConnector(
          name: 'verifyUpload',
          params: {
            'fileId': _i1.ParameterDescription(
              name: 'fileId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['file'] as _i9.FileEndpoint).verifyUpload(
                session,
                params['fileId'],
              ),
        ),
        'deleteFile': _i1.MethodConnector(
          name: 'deleteFile',
          params: {
            'fileId': _i1.ParameterDescription(
              name: 'fileId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['file'] as _i9.FileEndpoint).deleteFile(
                session,
                params['fileId'],
              ),
        ),
        'getFileUrl': _i1.MethodConnector(
          name: 'getFileUrl',
          params: {
            'fileId': _i1.ParameterDescription(
              name: 'fileId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['file'] as _i9.FileEndpoint).getFileUrl(
                session,
                params['fileId'],
              ),
        ),
        'checkScopes': _i1.MethodConnector(
          name: 'checkScopes',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['file'] as _i9.FileEndpoint).checkScopes(session),
        ),
        'getAuthUserId': _i1.MethodConnector(
          name: 'getAuthUserId',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['file'] as _i9.FileEndpoint).getAuthUserId(
                session,
              ),
        ),
      },
    );
    connectors['geminiAi'] = _i1.EndpointConnector(
      name: 'geminiAi',
      endpoint: endpoints['geminiAi']!,
      methodConnectors: {
        'generateGeminiText': _i1.MethodConnector(
          name: 'generateGeminiText',
          params: {
            'ingredients': _i1.ParameterDescription(
              name: 'ingredients',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['geminiAi'] as _i10.GeminiAiEndpoint)
                  .generateGeminiText(
                    session,
                    params['ingredients'],
                  ),
        ),
        'getGeminiTileText': _i1.MethodConnector(
          name: 'getGeminiTileText',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['geminiAi'] as _i10.GeminiAiEndpoint)
                  .getGeminiTileText(session),
        ),
        'checkScopes': _i1.MethodConnector(
          name: 'checkScopes',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['geminiAi'] as _i10.GeminiAiEndpoint)
                  .checkScopes(session),
        ),
        'getAuthUserId': _i1.MethodConnector(
          name: 'getAuthUserId',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['geminiAi'] as _i10.GeminiAiEndpoint)
                  .getAuthUserId(session),
        ),
      },
    );
    connectors['group'] = _i1.EndpointConnector(
      name: 'group',
      endpoint: endpoints['group']!,
      methodConnectors: {
        'createGroup': _i1.MethodConnector(
          name: 'createGroup',
          params: {
            'group': _i1.ParameterDescription(
              name: 'group',
              type: _i1.getType<_i25.Group>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['group'] as _i11.GroupEndpoint).createGroup(
                session,
                params['group'],
              ),
        ),
        'createArea': _i1.MethodConnector(
          name: 'createArea',
          params: {
            'area': _i1.ParameterDescription(
              name: 'area',
              type: _i1.getType<_i26.Area>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['group'] as _i11.GroupEndpoint).createArea(
                session,
                params['area'],
              ),
        ),
        'updateArea': _i1.MethodConnector(
          name: 'updateArea',
          params: {
            'area': _i1.ParameterDescription(
              name: 'area',
              type: _i1.getType<_i26.Area>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['group'] as _i11.GroupEndpoint).updateArea(
                session,
                params['area'],
              ),
        ),
        'deleteArea': _i1.MethodConnector(
          name: 'deleteArea',
          params: {
            'area': _i1.ParameterDescription(
              name: 'area',
              type: _i1.getType<_i26.Area>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['group'] as _i11.GroupEndpoint).deleteArea(
                session,
                params['area'],
              ),
        ),
        'deleteGroup': _i1.MethodConnector(
          name: 'deleteGroup',
          params: {
            'groupId': _i1.ParameterDescription(
              name: 'groupId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['group'] as _i11.GroupEndpoint).deleteGroup(
                session,
                params['groupId'],
              ),
        ),
        'updateGroup': _i1.MethodConnector(
          name: 'updateGroup',
          params: {
            'group': _i1.ParameterDescription(
              name: 'group',
              type: _i1.getType<_i25.Group>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['group'] as _i11.GroupEndpoint).updateGroup(
                session,
                params['group'],
              ),
        ),
        'getGroupsV2': _i1.MethodConnector(
          name: 'getGroupsV2',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['group'] as _i11.GroupEndpoint).getGroupsV2(
                session,
              ),
        ),
      },
    );
    connectors['groupMember'] = _i1.EndpointConnector(
      name: 'groupMember',
      endpoint: endpoints['groupMember']!,
      methodConnectors: {
        'getMembersByGroup': _i1.MethodConnector(
          name: 'getMembersByGroup',
          params: {
            'groupId': _i1.ParameterDescription(
              name: 'groupId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['groupMember'] as _i12.GroupMemberEndpoint)
                  .getMembersByGroup(
                    session,
                    params['groupId'],
                  ),
        ),
        'updateMemberRole': _i1.MethodConnector(
          name: 'updateMemberRole',
          params: {
            'memberId': _i1.ParameterDescription(
              name: 'memberId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'newRole': _i1.ParameterDescription(
              name: 'newRole',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['groupMember'] as _i12.GroupMemberEndpoint)
                  .updateMemberRole(
                    session,
                    params['memberId'],
                    params['newRole'],
                  ),
        ),
        'removeMember': _i1.MethodConnector(
          name: 'removeMember',
          params: {
            'memberId': _i1.ParameterDescription(
              name: 'memberId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['groupMember'] as _i12.GroupMemberEndpoint)
                  .removeMember(
                    session,
                    params['memberId'],
                  ),
        ),
        'checkScopes': _i1.MethodConnector(
          name: 'checkScopes',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['groupMember'] as _i12.GroupMemberEndpoint)
                  .checkScopes(session),
        ),
        'getAuthUserId': _i1.MethodConnector(
          name: 'getAuthUserId',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['groupMember'] as _i12.GroupMemberEndpoint)
                  .getAuthUserId(session),
        ),
      },
    );
    connectors['invitation'] = _i1.EndpointConnector(
      name: 'invitation',
      endpoint: endpoints['invitation']!,
      methodConnectors: {
        'createInvitation': _i1.MethodConnector(
          name: 'createInvitation',
          params: {
            'groupId': _i1.ParameterDescription(
              name: 'groupId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'role': _i1.ParameterDescription(
              name: 'role',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['invitation'] as _i13.InvitationEndpoint)
                  .createInvitation(
                    session,
                    params['groupId'],
                    params['role'],
                  ),
        ),
        'redeemInvitation': _i1.MethodConnector(
          name: 'redeemInvitation',
          params: {
            'token': _i1.ParameterDescription(
              name: 'token',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['invitation'] as _i13.InvitationEndpoint)
                  .redeemInvitation(
                    session,
                    params['token'],
                  ),
        ),
        'checkScopes': _i1.MethodConnector(
          name: 'checkScopes',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['invitation'] as _i13.InvitationEndpoint)
                  .checkScopes(session),
        ),
        'getAuthUserId': _i1.MethodConnector(
          name: 'getAuthUserId',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['invitation'] as _i13.InvitationEndpoint)
                  .getAuthUserId(session),
        ),
      },
    );
    connectors['sMTP'] = _i1.EndpointConnector(
      name: 'sMTP',
      endpoint: endpoints['sMTP']!,
      methodConnectors: {},
    );
    connectors['data'] = _i1.EndpointConnector(
      name: 'data',
      endpoint: endpoints['data']!,
      methodConnectors: {
        'getDataRange': _i1.MethodConnector(
          name: 'getDataRange',
          params: {
            'deviceSn': _i1.ParameterDescription(
              name: 'deviceSn',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'startTime': _i1.ParameterDescription(
              name: 'startTime',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'endTime': _i1.ParameterDescription(
              name: 'endTime',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['data'] as _i15.DataEndpoint).getDataRange(
                session,
                params['deviceSn'],
                params['startTime'],
                params['endTime'],
              ),
        ),
        'getDataHours': _i1.MethodConnector(
          name: 'getDataHours',
          params: {
            'deviceSn': _i1.ParameterDescription(
              name: 'deviceSn',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'hours': _i1.ParameterDescription(
              name: 'hours',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['data'] as _i15.DataEndpoint).getDataHours(
                session,
                params['deviceSn'],
                params['hours'],
              ),
        ),
      },
    );
    connectors['adminProduct'] = _i1.EndpointConnector(
      name: 'adminProduct',
      endpoint: endpoints['adminProduct']!,
      methodConnectors: {
        'createProduct': _i1.MethodConnector(
          name: 'createProduct',
          params: {
            'product': _i1.ParameterDescription(
              name: 'product',
              type: _i1.getType<_i27.Product>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['adminProduct'] as _i16.AdminProductEndpoint)
                      .createProduct(
                        session,
                        params['product'],
                      ),
        ),
        'addFeatureToProduct': _i1.MethodConnector(
          name: 'addFeatureToProduct',
          params: {
            'productId': _i1.ParameterDescription(
              name: 'productId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'featureName': _i1.ParameterDescription(
              name: 'featureName',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['adminProduct'] as _i16.AdminProductEndpoint)
                      .addFeatureToProduct(
                        session,
                        params['productId'],
                        params['featureName'],
                      ),
        ),
        'removeFeatureFromProduct': _i1.MethodConnector(
          name: 'removeFeatureFromProduct',
          params: {
            'product': _i1.ParameterDescription(
              name: 'product',
              type: _i1.getType<_i27.Product>(),
              nullable: false,
            ),
            'featureName': _i1.ParameterDescription(
              name: 'featureName',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['adminProduct'] as _i16.AdminProductEndpoint)
                      .removeFeatureFromProduct(
                        session,
                        params['product'],
                        params['featureName'],
                      ),
        ),
        'getProductById': _i1.MethodConnector(
          name: 'getProductById',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['adminProduct'] as _i16.AdminProductEndpoint)
                      .getProductById(
                        session,
                        params['id'],
                      ),
        ),
        'getProductByName': _i1.MethodConnector(
          name: 'getProductByName',
          params: {
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['adminProduct'] as _i16.AdminProductEndpoint)
                      .getProductByName(
                        session,
                        params['name'],
                      ),
        ),
        'getAllProducts': _i1.MethodConnector(
          name: 'getAllProducts',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['adminProduct'] as _i16.AdminProductEndpoint)
                      .getAllProducts(session),
        ),
        'getProductsByIsUsed': _i1.MethodConnector(
          name: 'getProductsByIsUsed',
          params: {
            'isUsed': _i1.ParameterDescription(
              name: 'isUsed',
              type: _i1.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['adminProduct'] as _i16.AdminProductEndpoint)
                      .getProductsByIsUsed(
                        session,
                        params['isUsed'],
                      ),
        ),
        'updateProduct': _i1.MethodConnector(
          name: 'updateProduct',
          params: {
            'product': _i1.ParameterDescription(
              name: 'product',
              type: _i1.getType<_i27.Product>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['adminProduct'] as _i16.AdminProductEndpoint)
                      .updateProduct(
                        session,
                        params['product'],
                      ),
        ),
        'deleteProduct': _i1.MethodConnector(
          name: 'deleteProduct',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['adminProduct'] as _i16.AdminProductEndpoint)
                      .deleteProduct(
                        session,
                        params['id'],
                      ),
        ),
        'checkScopes': _i1.MethodConnector(
          name: 'checkScopes',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['adminProduct'] as _i16.AdminProductEndpoint)
                      .checkScopes(session),
        ),
        'getAuthUserId': _i1.MethodConnector(
          name: 'getAuthUserId',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['adminProduct'] as _i16.AdminProductEndpoint)
                      .getAuthUserId(session),
        ),
      },
    );
    connectors['rule'] = _i1.EndpointConnector(
      name: 'rule',
      endpoint: endpoints['rule']!,
      methodConnectors: {
        'getRules': _i1.MethodConnector(
          name: 'getRules',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['rule'] as _i17.RuleEndpoint).getRules(session),
        ),
        'getMyRules': _i1.MethodConnector(
          name: 'getMyRules',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['rule'] as _i17.RuleEndpoint).getMyRules(session),
        ),
        'createRule': _i1.MethodConnector(
          name: 'createRule',
          params: {
            'rule': _i1.ParameterDescription(
              name: 'rule',
              type: _i1.getType<_i28.AutomationRule>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rule'] as _i17.RuleEndpoint).createRule(
                session,
                params['rule'],
              ),
        ),
        'updateRule': _i1.MethodConnector(
          name: 'updateRule',
          params: {
            'rule': _i1.ParameterDescription(
              name: 'rule',
              type: _i1.getType<_i28.AutomationRule>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rule'] as _i17.RuleEndpoint).updateRule(
                session,
                params['rule'],
              ),
        ),
        'deleteRule': _i1.MethodConnector(
          name: 'deleteRule',
          params: {
            'ruleId': _i1.ParameterDescription(
              name: 'ruleId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rule'] as _i17.RuleEndpoint).deleteRule(
                session,
                params['ruleId'],
              ),
        ),
        'toggleRule': _i1.MethodConnector(
          name: 'toggleRule',
          params: {
            'ruleId': _i1.ParameterDescription(
              name: 'ruleId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'enabled': _i1.ParameterDescription(
              name: 'enabled',
              type: _i1.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rule'] as _i17.RuleEndpoint).toggleRule(
                session,
                params['ruleId'],
                params['enabled'],
              ),
        ),
        'checkScopes': _i1.MethodConnector(
          name: 'checkScopes',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['rule'] as _i17.RuleEndpoint).checkScopes(session),
        ),
        'getAuthUserId': _i1.MethodConnector(
          name: 'getAuthUserId',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['rule'] as _i17.RuleEndpoint).getAuthUserId(
                session,
              ),
        ),
      },
    );
    connectors['subscription'] = _i1.EndpointConnector(
      name: 'subscription',
      endpoint: endpoints['subscription']!,
      methodConnectors: {
        'getBillingSummary': _i1.MethodConnector(
          name: 'getBillingSummary',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['subscription'] as _i18.SubscriptionEndpoint)
                      .getBillingSummary(session),
        ),
      },
    );
    connectors['streamRoom'] = _i1.EndpointConnector(
      name: 'streamRoom',
      endpoint: endpoints['streamRoom']!,
      methodConnectors: {
        'create': _i1.MethodConnector(
          name: 'create',
          params: {
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['streamRoom'] as _i19.StreamRoomEndpoint).create(
                    session,
                    params['name'],
                  ),
        ),
        'join': _i1.MethodConnector(
          name: 'join',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'secretKey': _i1.ParameterDescription(
              name: 'secretKey',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['streamRoom'] as _i19.StreamRoomEndpoint).join(
                    session,
                    params['roomId'],
                    params['secretKey'],
                  ),
        ),
        'leave': _i1.MethodConnector(
          name: 'leave',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['streamRoom'] as _i19.StreamRoomEndpoint).leave(
                    session,
                    params['roomId'],
                  ),
        ),
        'kickMember': _i1.MethodConnector(
          name: 'kickMember',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'targetMemberId': _i1.ParameterDescription(
              name: 'targetMemberId',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['streamRoom'] as _i19.StreamRoomEndpoint)
                  .kickMember(
                    session,
                    params['roomId'],
                    params['targetMemberId'],
                  ),
        ),
        'sendMessage': _i1.MethodConnector(
          name: 'sendMessage',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'content': _i1.ParameterDescription(
              name: 'content',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'fileId': _i1.ParameterDescription(
              name: 'fileId',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['streamRoom'] as _i19.StreamRoomEndpoint)
                  .sendMessage(
                    session,
                    params['roomId'],
                    params['content'],
                    fileId: params['fileId'],
                  ),
        ),
        'getRoomHistory': _i1.MethodConnector(
          name: 'getRoomHistory',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'limit': _i1.ParameterDescription(
              name: 'limit',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'offset': _i1.ParameterDescription(
              name: 'offset',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['streamRoom'] as _i19.StreamRoomEndpoint)
                  .getRoomHistory(
                    session,
                    params['roomId'],
                    limit: params['limit'],
                    offset: params['offset'],
                  ),
        ),
        'checkScopes': _i1.MethodConnector(
          name: 'checkScopes',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['streamRoom'] as _i19.StreamRoomEndpoint)
                  .checkScopes(session),
        ),
        'getAuthUserId': _i1.MethodConnector(
          name: 'getAuthUserId',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['streamRoom'] as _i19.StreamRoomEndpoint)
                  .getAuthUserId(session),
        ),
        'watchRoomMessages': _i1.MethodStreamConnector(
          name: 'watchRoomMessages',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _i1.MethodStreamReturnType.streamType,
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['streamRoom'] as _i19.StreamRoomEndpoint)
                  .watchRoomMessages(
                    session,
                    params['roomId'],
                  ),
        ),
        'watchMyStream': _i1.MethodStreamConnector(
          name: 'watchMyStream',
          params: {},
          streamParams: {},
          returnType: _i1.MethodStreamReturnType.streamType,
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['streamRoom'] as _i19.StreamRoomEndpoint)
                  .watchMyStream(session),
        ),
      },
    );
    connectors['test'] = _i1.EndpointConnector(
      name: 'test',
      endpoint: endpoints['test']!,
      methodConnectors: {
        'getTest': _i1.MethodConnector(
          name: 'getTest',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['test'] as _i20.TestEndpoint).getTest(session),
        ),
        'setTest': _i1.MethodConnector(
          name: 'setTest',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['test'] as _i20.TestEndpoint).setTest(session),
        ),
      },
    );
    connectors['userProfileEdit'] = _i1.EndpointConnector(
      name: 'userProfileEdit',
      endpoint: endpoints['userProfileEdit']!,
      methodConnectors: {
        'findById': _i1.MethodConnector(
          name: 'findById',
          params: {
            'authUserId': _i1.ParameterDescription(
              name: 'authUserId',
              type: _i1.getType<_i1.UuidValue>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userProfileEdit'] as _i21.UserProfileEditEndpoint)
                      .findById(
                        session,
                        params['authUserId'],
                      ),
        ),
        'update': _i1.MethodConnector(
          name: 'update',
          params: {
            'userProfile': _i1.ParameterDescription(
              name: 'userProfile',
              type: _i1.getType<_i29.UserProfile>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userProfileEdit'] as _i21.UserProfileEditEndpoint)
                      .update(
                        session,
                        params['userProfile'],
                      ),
        ),
        'delete': _i1.MethodConnector(
          name: 'delete',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userProfileEdit'] as _i21.UserProfileEditEndpoint)
                      .delete(session),
        ),
        'removeUserImage': _i1.MethodConnector(
          name: 'removeUserImage',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userProfileEdit'] as _i21.UserProfileEditEndpoint)
                      .removeUserImage(session),
        ),
        'setUserImage': _i1.MethodConnector(
          name: 'setUserImage',
          params: {
            'image': _i1.ParameterDescription(
              name: 'image',
              type: _i1.getType<_i30.ByteData>(),
              nullable: false,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userProfileEdit'] as _i21.UserProfileEditEndpoint)
                      .setUserImage(
                        session,
                        params['image'],
                      ),
        ),
        'changeUserName': _i1.MethodConnector(
          name: 'changeUserName',
          params: {
            'userName': _i1.ParameterDescription(
              name: 'userName',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userProfileEdit'] as _i21.UserProfileEditEndpoint)
                      .changeUserName(
                        session,
                        params['userName'],
                      ),
        ),
        'changeFullName': _i1.MethodConnector(
          name: 'changeFullName',
          params: {
            'fullName': _i1.ParameterDescription(
              name: 'fullName',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userProfileEdit'] as _i21.UserProfileEditEndpoint)
                      .changeFullName(
                        session,
                        params['fullName'],
                      ),
        ),
        'get': _i1.MethodConnector(
          name: 'get',
          params: {},
          call:
              (
                _i1.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['userProfileEdit'] as _i21.UserProfileEditEndpoint)
                      .get(session),
        ),
      },
    );
    modules['serverpod_auth_idp'] = _i31.Endpoints()
      ..initializeEndpoints(server);
    modules['serverpod_auth_core'] = _i29.Endpoints()
      ..initializeEndpoints(server);
  }

  @override
  _i1.FutureCallDispatch? get futureCalls {
    return _i32.FutureCalls();
  }
}

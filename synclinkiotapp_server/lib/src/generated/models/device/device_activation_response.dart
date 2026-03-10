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

abstract class DeviceActivationResponse
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  DeviceActivationResponse._({
    required this.deviceSecret,
    required this.mqttHost,
    required this.mqttPort,
    required this.clientId,
  });

  factory DeviceActivationResponse({
    required String deviceSecret,
    required String mqttHost,
    required int mqttPort,
    required String clientId,
  }) = _DeviceActivationResponseImpl;

  factory DeviceActivationResponse.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return DeviceActivationResponse(
      deviceSecret: jsonSerialization['deviceSecret'] as String,
      mqttHost: jsonSerialization['mqttHost'] as String,
      mqttPort: jsonSerialization['mqttPort'] as int,
      clientId: jsonSerialization['clientId'] as String,
    );
  }

  String deviceSecret;

  String mqttHost;

  int mqttPort;

  String clientId;

  /// Returns a shallow copy of this [DeviceActivationResponse]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  DeviceActivationResponse copyWith({
    String? deviceSecret,
    String? mqttHost,
    int? mqttPort,
    String? clientId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DeviceActivationResponse',
      'deviceSecret': deviceSecret,
      'mqttHost': mqttHost,
      'mqttPort': mqttPort,
      'clientId': clientId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DeviceActivationResponse',
      'deviceSecret': deviceSecret,
      'mqttHost': mqttHost,
      'mqttPort': mqttPort,
      'clientId': clientId,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _DeviceActivationResponseImpl extends DeviceActivationResponse {
  _DeviceActivationResponseImpl({
    required String deviceSecret,
    required String mqttHost,
    required int mqttPort,
    required String clientId,
  }) : super._(
         deviceSecret: deviceSecret,
         mqttHost: mqttHost,
         mqttPort: mqttPort,
         clientId: clientId,
       );

  /// Returns a shallow copy of this [DeviceActivationResponse]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  DeviceActivationResponse copyWith({
    String? deviceSecret,
    String? mqttHost,
    int? mqttPort,
    String? clientId,
  }) {
    return DeviceActivationResponse(
      deviceSecret: deviceSecret ?? this.deviceSecret,
      mqttHost: mqttHost ?? this.mqttHost,
      mqttPort: mqttPort ?? this.mqttPort,
      clientId: clientId ?? this.clientId,
    );
  }
}

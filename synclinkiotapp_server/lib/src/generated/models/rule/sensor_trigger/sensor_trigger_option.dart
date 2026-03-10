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
import '../../../models/device/device_deature_type.dart' as _i2;

abstract class SensorTriggerOption
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  SensorTriggerOption._({
    required this.serial,
    required this.displayName,
    required this.featureLabel,
    required this.featureName,
    required this.featureType,
  });

  factory SensorTriggerOption({
    required String serial,
    required String displayName,
    required String featureLabel,
    required String featureName,
    required _i2.DeviceFeatureType featureType,
  }) = _SensorTriggerOptionImpl;

  factory SensorTriggerOption.fromJson(Map<String, dynamic> jsonSerialization) {
    return SensorTriggerOption(
      serial: jsonSerialization['serial'] as String,
      displayName: jsonSerialization['displayName'] as String,
      featureLabel: jsonSerialization['featureLabel'] as String,
      featureName: jsonSerialization['featureName'] as String,
      featureType: _i2.DeviceFeatureType.fromJson(
        (jsonSerialization['featureType'] as String),
      ),
    );
  }

  String serial;

  String displayName;

  String featureLabel;

  String featureName;

  _i2.DeviceFeatureType featureType;

  /// Returns a shallow copy of this [SensorTriggerOption]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  SensorTriggerOption copyWith({
    String? serial,
    String? displayName,
    String? featureLabel,
    String? featureName,
    _i2.DeviceFeatureType? featureType,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SensorTriggerOption',
      'serial': serial,
      'displayName': displayName,
      'featureLabel': featureLabel,
      'featureName': featureName,
      'featureType': featureType.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SensorTriggerOption',
      'serial': serial,
      'displayName': displayName,
      'featureLabel': featureLabel,
      'featureName': featureName,
      'featureType': featureType.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _SensorTriggerOptionImpl extends SensorTriggerOption {
  _SensorTriggerOptionImpl({
    required String serial,
    required String displayName,
    required String featureLabel,
    required String featureName,
    required _i2.DeviceFeatureType featureType,
  }) : super._(
         serial: serial,
         displayName: displayName,
         featureLabel: featureLabel,
         featureName: featureName,
         featureType: featureType,
       );

  /// Returns a shallow copy of this [SensorTriggerOption]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  SensorTriggerOption copyWith({
    String? serial,
    String? displayName,
    String? featureLabel,
    String? featureName,
    _i2.DeviceFeatureType? featureType,
  }) {
    return SensorTriggerOption(
      serial: serial ?? this.serial,
      displayName: displayName ?? this.displayName,
      featureLabel: featureLabel ?? this.featureLabel,
      featureName: featureName ?? this.featureName,
      featureType: featureType ?? this.featureType,
    );
  }
}

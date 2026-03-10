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

abstract class DeviceTelemetry implements _i1.SerializableModel {
  DeviceTelemetry._({
    this.id,
    this.deviceId,
    required this.featureName,
    String? value,
    DateTime? createdAt,
  }) : value = value ?? '',
       createdAt = createdAt ?? DateTime.now();

  factory DeviceTelemetry({
    int? id,
    int? deviceId,
    required String featureName,
    String? value,
    DateTime? createdAt,
  }) = _DeviceTelemetryImpl;

  factory DeviceTelemetry.fromJson(Map<String, dynamic> jsonSerialization) {
    return DeviceTelemetry(
      id: jsonSerialization['id'] as int?,
      deviceId: jsonSerialization['deviceId'] as int?,
      featureName: jsonSerialization['featureName'] as String,
      value: jsonSerialization['value'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int? deviceId;

  String featureName;

  String value;

  DateTime createdAt;

  /// Returns a shallow copy of this [DeviceTelemetry]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  DeviceTelemetry copyWith({
    int? id,
    int? deviceId,
    String? featureName,
    String? value,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DeviceTelemetry',
      if (id != null) 'id': id,
      if (deviceId != null) 'deviceId': deviceId,
      'featureName': featureName,
      'value': value,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DeviceTelemetryImpl extends DeviceTelemetry {
  _DeviceTelemetryImpl({
    int? id,
    int? deviceId,
    required String featureName,
    String? value,
    DateTime? createdAt,
  }) : super._(
         id: id,
         deviceId: deviceId,
         featureName: featureName,
         value: value,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [DeviceTelemetry]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  DeviceTelemetry copyWith({
    Object? id = _Undefined,
    Object? deviceId = _Undefined,
    String? featureName,
    String? value,
    DateTime? createdAt,
  }) {
    return DeviceTelemetry(
      id: id is int? ? id : this.id,
      deviceId: deviceId is int? ? deviceId : this.deviceId,
      featureName: featureName ?? this.featureName,
      value: value ?? this.value,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

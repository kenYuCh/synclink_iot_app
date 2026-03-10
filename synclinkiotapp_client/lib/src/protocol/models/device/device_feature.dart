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
import '../../models/device/device_deature_type.dart' as _i2;

abstract class DeviceFeatureName implements _i1.SerializableModel {
  DeviceFeatureName._({
    this.id,
    required this.name,
    required this.unit,
    required this.type,
    this.label,
    required this.featureType,
    double? min,
    double? max,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : min = min ?? 0.0,
       max = max ?? 1000.0,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory DeviceFeatureName({
    int? id,
    required String name,
    required String unit,
    required String type,
    String? label,
    required _i2.DeviceFeatureType featureType,
    double? min,
    double? max,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _DeviceFeatureNameImpl;

  factory DeviceFeatureName.fromJson(Map<String, dynamic> jsonSerialization) {
    return DeviceFeatureName(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      unit: jsonSerialization['unit'] as String,
      type: jsonSerialization['type'] as String,
      label: jsonSerialization['label'] as String?,
      featureType: _i2.DeviceFeatureType.fromJson(
        (jsonSerialization['featureType'] as String),
      ),
      min: (jsonSerialization['min'] as num?)?.toDouble(),
      max: (jsonSerialization['max'] as num?)?.toDouble(),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  String unit;

  String type;

  String? label;

  _i2.DeviceFeatureType featureType;

  double? min;

  double? max;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [DeviceFeatureName]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  DeviceFeatureName copyWith({
    int? id,
    String? name,
    String? unit,
    String? type,
    String? label,
    _i2.DeviceFeatureType? featureType,
    double? min,
    double? max,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DeviceFeatureName',
      if (id != null) 'id': id,
      'name': name,
      'unit': unit,
      'type': type,
      if (label != null) 'label': label,
      'featureType': featureType.toJson(),
      if (min != null) 'min': min,
      if (max != null) 'max': max,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DeviceFeatureNameImpl extends DeviceFeatureName {
  _DeviceFeatureNameImpl({
    int? id,
    required String name,
    required String unit,
    required String type,
    String? label,
    required _i2.DeviceFeatureType featureType,
    double? min,
    double? max,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         name: name,
         unit: unit,
         type: type,
         label: label,
         featureType: featureType,
         min: min,
         max: max,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [DeviceFeatureName]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  DeviceFeatureName copyWith({
    Object? id = _Undefined,
    String? name,
    String? unit,
    String? type,
    Object? label = _Undefined,
    _i2.DeviceFeatureType? featureType,
    Object? min = _Undefined,
    Object? max = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return DeviceFeatureName(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      unit: unit ?? this.unit,
      type: type ?? this.type,
      label: label is String? ? label : this.label,
      featureType: featureType ?? this.featureType,
      min: min is double? ? min : this.min,
      max: max is double? ? max : this.max,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

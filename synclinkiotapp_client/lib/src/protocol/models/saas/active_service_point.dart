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
import '../../models/device/device.dart' as _i2;
import '../../models/device/device_feature.dart' as _i3;
import 'package:synclinkiotapp_client/src/protocol/protocol.dart' as _i4;

abstract class ActiveServicePoint implements _i1.SerializableModel {
  ActiveServicePoint._({
    this.id,
    required this.deviceId,
    this.device,
    required this.featureId,
    this.feature,
    bool? isPaid,
    double? monthlyPrice,
    this.lastValue,
    DateTime? updatedAt,
  }) : isPaid = isPaid ?? true,
       monthlyPrice = monthlyPrice ?? 5.0,
       updatedAt = updatedAt ?? DateTime.now();

  factory ActiveServicePoint({
    int? id,
    required int deviceId,
    _i2.Device? device,
    required int featureId,
    _i3.DeviceFeatureName? feature,
    bool? isPaid,
    double? monthlyPrice,
    String? lastValue,
    DateTime? updatedAt,
  }) = _ActiveServicePointImpl;

  factory ActiveServicePoint.fromJson(Map<String, dynamic> jsonSerialization) {
    return ActiveServicePoint(
      id: jsonSerialization['id'] as int?,
      deviceId: jsonSerialization['deviceId'] as int,
      device: jsonSerialization['device'] == null
          ? null
          : _i4.Protocol().deserialize<_i2.Device>(jsonSerialization['device']),
      featureId: jsonSerialization['featureId'] as int,
      feature: jsonSerialization['feature'] == null
          ? null
          : _i4.Protocol().deserialize<_i3.DeviceFeatureName>(
              jsonSerialization['feature'],
            ),
      isPaid: jsonSerialization['isPaid'] as bool?,
      monthlyPrice: (jsonSerialization['monthlyPrice'] as num?)?.toDouble(),
      lastValue: jsonSerialization['lastValue'] as String?,
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int deviceId;

  _i2.Device? device;

  int featureId;

  _i3.DeviceFeatureName? feature;

  bool isPaid;

  double monthlyPrice;

  String? lastValue;

  DateTime updatedAt;

  /// Returns a shallow copy of this [ActiveServicePoint]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ActiveServicePoint copyWith({
    int? id,
    int? deviceId,
    _i2.Device? device,
    int? featureId,
    _i3.DeviceFeatureName? feature,
    bool? isPaid,
    double? monthlyPrice,
    String? lastValue,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ActiveServicePoint',
      if (id != null) 'id': id,
      'deviceId': deviceId,
      if (device != null) 'device': device?.toJson(),
      'featureId': featureId,
      if (feature != null) 'feature': feature?.toJson(),
      'isPaid': isPaid,
      'monthlyPrice': monthlyPrice,
      if (lastValue != null) 'lastValue': lastValue,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ActiveServicePointImpl extends ActiveServicePoint {
  _ActiveServicePointImpl({
    int? id,
    required int deviceId,
    _i2.Device? device,
    required int featureId,
    _i3.DeviceFeatureName? feature,
    bool? isPaid,
    double? monthlyPrice,
    String? lastValue,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         deviceId: deviceId,
         device: device,
         featureId: featureId,
         feature: feature,
         isPaid: isPaid,
         monthlyPrice: monthlyPrice,
         lastValue: lastValue,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ActiveServicePoint]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ActiveServicePoint copyWith({
    Object? id = _Undefined,
    int? deviceId,
    Object? device = _Undefined,
    int? featureId,
    Object? feature = _Undefined,
    bool? isPaid,
    double? monthlyPrice,
    Object? lastValue = _Undefined,
    DateTime? updatedAt,
  }) {
    return ActiveServicePoint(
      id: id is int? ? id : this.id,
      deviceId: deviceId ?? this.deviceId,
      device: device is _i2.Device? ? device : this.device?.copyWith(),
      featureId: featureId ?? this.featureId,
      feature: feature is _i3.DeviceFeatureName?
          ? feature
          : this.feature?.copyWith(),
      isPaid: isPaid ?? this.isPaid,
      monthlyPrice: monthlyPrice ?? this.monthlyPrice,
      lastValue: lastValue is String? ? lastValue : this.lastValue,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

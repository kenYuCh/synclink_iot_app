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
import '../../models/helper/featureValue.dart' as _i2;
import 'package:synclinkiotapp_client/src/protocol/protocol.dart' as _i3;

abstract class DataFeature implements _i1.SerializableModel {
  DataFeature._({
    this.id,
    DateTime? time,
    String? deviceId,
    required this.featureValue,
  }) : time = time ?? DateTime.now(),
       deviceId = deviceId ?? '';

  factory DataFeature({
    int? id,
    DateTime? time,
    String? deviceId,
    required List<_i2.FeatureValue?> featureValue,
  }) = _DataFeatureImpl;

  factory DataFeature.fromJson(Map<String, dynamic> jsonSerialization) {
    return DataFeature(
      id: jsonSerialization['id'] as int?,
      time: jsonSerialization['time'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['time']),
      deviceId: jsonSerialization['deviceId'] as String?,
      featureValue: _i3.Protocol().deserialize<List<_i2.FeatureValue?>>(
        jsonSerialization['featureValue'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  DateTime time;

  String? deviceId;

  List<_i2.FeatureValue?> featureValue;

  /// Returns a shallow copy of this [DataFeature]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  DataFeature copyWith({
    int? id,
    DateTime? time,
    String? deviceId,
    List<_i2.FeatureValue?>? featureValue,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DataFeature',
      if (id != null) 'id': id,
      'time': time.toJson(),
      if (deviceId != null) 'deviceId': deviceId,
      'featureValue': featureValue.toJson(valueToJson: (v) => v?.toJson()),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DataFeatureImpl extends DataFeature {
  _DataFeatureImpl({
    int? id,
    DateTime? time,
    String? deviceId,
    required List<_i2.FeatureValue?> featureValue,
  }) : super._(
         id: id,
         time: time,
         deviceId: deviceId,
         featureValue: featureValue,
       );

  /// Returns a shallow copy of this [DataFeature]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  DataFeature copyWith({
    Object? id = _Undefined,
    DateTime? time,
    Object? deviceId = _Undefined,
    List<_i2.FeatureValue?>? featureValue,
  }) {
    return DataFeature(
      id: id is int? ? id : this.id,
      time: time ?? this.time,
      deviceId: deviceId is String? ? deviceId : this.deviceId,
      featureValue:
          featureValue ??
          this.featureValue.map((e0) => e0?.copyWith()).toList(),
    );
  }
}

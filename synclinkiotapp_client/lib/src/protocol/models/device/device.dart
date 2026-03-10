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
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i2;
import '../../models/device/device_feature.dart' as _i3;
import 'package:synclinkiotapp_client/src/protocol/protocol.dart' as _i4;

abstract class Device implements _i1.SerializableModel {
  Device._({
    this.id,
    this.displayName,
    required this.sn,
    this.chipId,
    String? status,
    required this.authUserId,
    this.authUser,
    this.parentDeviceId,
    this.groupId,
    this.areaId,
    this.productId,
    required this.features,
    this.lastSeenAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : status = status ?? 'pending',
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Device({
    int? id,
    String? displayName,
    required String sn,
    String? chipId,
    String? status,
    required _i1.UuidValue authUserId,
    _i2.AuthUser? authUser,
    int? parentDeviceId,
    int? groupId,
    int? areaId,
    int? productId,
    required List<_i3.DeviceFeatureName?> features,
    DateTime? lastSeenAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _DeviceImpl;

  factory Device.fromJson(Map<String, dynamic> jsonSerialization) {
    return Device(
      id: jsonSerialization['id'] as int?,
      displayName: jsonSerialization['displayName'] as String?,
      sn: jsonSerialization['sn'] as String,
      chipId: jsonSerialization['chipId'] as String?,
      status: jsonSerialization['status'] as String?,
      authUserId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i4.Protocol().deserialize<_i2.AuthUser>(
              jsonSerialization['authUser'],
            ),
      parentDeviceId: jsonSerialization['parentDeviceId'] as int?,
      groupId: jsonSerialization['groupId'] as int?,
      areaId: jsonSerialization['areaId'] as int?,
      productId: jsonSerialization['productId'] as int?,
      features: _i4.Protocol().deserialize<List<_i3.DeviceFeatureName?>>(
        jsonSerialization['features'],
      ),
      lastSeenAt: jsonSerialization['lastSeenAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['lastSeenAt']),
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

  String? displayName;

  String sn;

  String? chipId;

  String status;

  _i1.UuidValue authUserId;

  _i2.AuthUser? authUser;

  int? parentDeviceId;

  int? groupId;

  int? areaId;

  int? productId;

  List<_i3.DeviceFeatureName?> features;

  DateTime? lastSeenAt;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Device]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Device copyWith({
    int? id,
    String? displayName,
    String? sn,
    String? chipId,
    String? status,
    _i1.UuidValue? authUserId,
    _i2.AuthUser? authUser,
    int? parentDeviceId,
    int? groupId,
    int? areaId,
    int? productId,
    List<_i3.DeviceFeatureName?>? features,
    DateTime? lastSeenAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Device',
      if (id != null) 'id': id,
      if (displayName != null) 'displayName': displayName,
      'sn': sn,
      if (chipId != null) 'chipId': chipId,
      'status': status,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      if (parentDeviceId != null) 'parentDeviceId': parentDeviceId,
      if (groupId != null) 'groupId': groupId,
      if (areaId != null) 'areaId': areaId,
      if (productId != null) 'productId': productId,
      'features': features.toJson(valueToJson: (v) => v?.toJson()),
      if (lastSeenAt != null) 'lastSeenAt': lastSeenAt?.toJson(),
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

class _DeviceImpl extends Device {
  _DeviceImpl({
    int? id,
    String? displayName,
    required String sn,
    String? chipId,
    String? status,
    required _i1.UuidValue authUserId,
    _i2.AuthUser? authUser,
    int? parentDeviceId,
    int? groupId,
    int? areaId,
    int? productId,
    required List<_i3.DeviceFeatureName?> features,
    DateTime? lastSeenAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         displayName: displayName,
         sn: sn,
         chipId: chipId,
         status: status,
         authUserId: authUserId,
         authUser: authUser,
         parentDeviceId: parentDeviceId,
         groupId: groupId,
         areaId: areaId,
         productId: productId,
         features: features,
         lastSeenAt: lastSeenAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Device]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Device copyWith({
    Object? id = _Undefined,
    Object? displayName = _Undefined,
    String? sn,
    Object? chipId = _Undefined,
    String? status,
    _i1.UuidValue? authUserId,
    Object? authUser = _Undefined,
    Object? parentDeviceId = _Undefined,
    Object? groupId = _Undefined,
    Object? areaId = _Undefined,
    Object? productId = _Undefined,
    List<_i3.DeviceFeatureName?>? features,
    Object? lastSeenAt = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Device(
      id: id is int? ? id : this.id,
      displayName: displayName is String? ? displayName : this.displayName,
      sn: sn ?? this.sn,
      chipId: chipId is String? ? chipId : this.chipId,
      status: status ?? this.status,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _i2.AuthUser?
          ? authUser
          : this.authUser?.copyWith(),
      parentDeviceId: parentDeviceId is int?
          ? parentDeviceId
          : this.parentDeviceId,
      groupId: groupId is int? ? groupId : this.groupId,
      areaId: areaId is int? ? areaId : this.areaId,
      productId: productId is int? ? productId : this.productId,
      features: features ?? this.features.map((e0) => e0?.copyWith()).toList(),
      lastSeenAt: lastSeenAt is DateTime? ? lastSeenAt : this.lastSeenAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

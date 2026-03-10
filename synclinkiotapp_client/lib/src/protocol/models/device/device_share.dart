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
import 'package:synclinkiotapp_client/src/protocol/protocol.dart' as _i3;

abstract class DeviceShare implements _i1.SerializableModel {
  DeviceShare._({
    this.id,
    required this.ownerIdId,
    this.ownerId,
    required this.receiverIdId,
    this.receiverId,
    required this.deviceId,
    String? accessLevel,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : accessLevel = accessLevel ?? 'editor',
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory DeviceShare({
    int? id,
    required _i1.UuidValue ownerIdId,
    _i2.AuthUser? ownerId,
    required _i1.UuidValue receiverIdId,
    _i2.AuthUser? receiverId,
    required int deviceId,
    String? accessLevel,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _DeviceShareImpl;

  factory DeviceShare.fromJson(Map<String, dynamic> jsonSerialization) {
    return DeviceShare(
      id: jsonSerialization['id'] as int?,
      ownerIdId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['ownerIdId'],
      ),
      ownerId: jsonSerialization['ownerId'] == null
          ? null
          : _i3.Protocol().deserialize<_i2.AuthUser>(
              jsonSerialization['ownerId'],
            ),
      receiverIdId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['receiverIdId'],
      ),
      receiverId: jsonSerialization['receiverId'] == null
          ? null
          : _i3.Protocol().deserialize<_i2.AuthUser>(
              jsonSerialization['receiverId'],
            ),
      deviceId: jsonSerialization['deviceId'] as int,
      accessLevel: jsonSerialization['accessLevel'] as String?,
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

  _i1.UuidValue ownerIdId;

  _i2.AuthUser? ownerId;

  _i1.UuidValue receiverIdId;

  _i2.AuthUser? receiverId;

  int deviceId;

  String accessLevel;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [DeviceShare]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  DeviceShare copyWith({
    int? id,
    _i1.UuidValue? ownerIdId,
    _i2.AuthUser? ownerId,
    _i1.UuidValue? receiverIdId,
    _i2.AuthUser? receiverId,
    int? deviceId,
    String? accessLevel,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DeviceShare',
      if (id != null) 'id': id,
      'ownerIdId': ownerIdId.toJson(),
      if (ownerId != null) 'ownerId': ownerId?.toJson(),
      'receiverIdId': receiverIdId.toJson(),
      if (receiverId != null) 'receiverId': receiverId?.toJson(),
      'deviceId': deviceId,
      'accessLevel': accessLevel,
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

class _DeviceShareImpl extends DeviceShare {
  _DeviceShareImpl({
    int? id,
    required _i1.UuidValue ownerIdId,
    _i2.AuthUser? ownerId,
    required _i1.UuidValue receiverIdId,
    _i2.AuthUser? receiverId,
    required int deviceId,
    String? accessLevel,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         ownerIdId: ownerIdId,
         ownerId: ownerId,
         receiverIdId: receiverIdId,
         receiverId: receiverId,
         deviceId: deviceId,
         accessLevel: accessLevel,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [DeviceShare]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  DeviceShare copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? ownerIdId,
    Object? ownerId = _Undefined,
    _i1.UuidValue? receiverIdId,
    Object? receiverId = _Undefined,
    int? deviceId,
    String? accessLevel,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return DeviceShare(
      id: id is int? ? id : this.id,
      ownerIdId: ownerIdId ?? this.ownerIdId,
      ownerId: ownerId is _i2.AuthUser? ? ownerId : this.ownerId?.copyWith(),
      receiverIdId: receiverIdId ?? this.receiverIdId,
      receiverId: receiverId is _i2.AuthUser?
          ? receiverId
          : this.receiverId?.copyWith(),
      deviceId: deviceId ?? this.deviceId,
      accessLevel: accessLevel ?? this.accessLevel,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

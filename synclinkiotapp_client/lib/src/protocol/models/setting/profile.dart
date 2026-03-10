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

abstract class ProfileModel implements _i1.SerializableModel {
  ProfileModel._({
    this.id,
    required this.account,
    required this.address,
    required this.phone,
    required this.authUserId,
    this.authUser,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory ProfileModel({
    int? id,
    required String account,
    required String address,
    required String phone,
    required _i1.UuidValue authUserId,
    _i2.AuthUser? authUser,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ProfileModelImpl;

  factory ProfileModel.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProfileModel(
      id: jsonSerialization['id'] as int?,
      account: jsonSerialization['account'] as String,
      address: jsonSerialization['address'] as String,
      phone: jsonSerialization['phone'] as String,
      authUserId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i3.Protocol().deserialize<_i2.AuthUser>(
              jsonSerialization['authUser'],
            ),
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

  String account;

  String address;

  String phone;

  _i1.UuidValue authUserId;

  _i2.AuthUser? authUser;

  DateTime? createdAt;

  DateTime? updatedAt;

  /// Returns a shallow copy of this [ProfileModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ProfileModel copyWith({
    int? id,
    String? account,
    String? address,
    String? phone,
    _i1.UuidValue? authUserId,
    _i2.AuthUser? authUser,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProfileModel',
      if (id != null) 'id': id,
      'account': account,
      'address': address,
      'phone': phone,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      if (createdAt != null) 'createdAt': createdAt?.toJson(),
      if (updatedAt != null) 'updatedAt': updatedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProfileModelImpl extends ProfileModel {
  _ProfileModelImpl({
    int? id,
    required String account,
    required String address,
    required String phone,
    required _i1.UuidValue authUserId,
    _i2.AuthUser? authUser,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         account: account,
         address: address,
         phone: phone,
         authUserId: authUserId,
         authUser: authUser,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ProfileModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ProfileModel copyWith({
    Object? id = _Undefined,
    String? account,
    String? address,
    String? phone,
    _i1.UuidValue? authUserId,
    Object? authUser = _Undefined,
    Object? createdAt = _Undefined,
    Object? updatedAt = _Undefined,
  }) {
    return ProfileModel(
      id: id is int? ? id : this.id,
      account: account ?? this.account,
      address: address ?? this.address,
      phone: phone ?? this.phone,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _i2.AuthUser?
          ? authUser
          : this.authUser?.copyWith(),
      createdAt: createdAt is DateTime? ? createdAt : this.createdAt,
      updatedAt: updatedAt is DateTime? ? updatedAt : this.updatedAt,
    );
  }
}

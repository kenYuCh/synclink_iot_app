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
import '../models/group.dart' as _i2;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i3;
import 'package:synclinkiotapp_client/src/protocol/protocol.dart' as _i4;

abstract class GroupMember implements _i1.SerializableModel {
  GroupMember._({
    this.id,
    required this.groupId,
    this.group,
    required this.authUserId,
    this.authUser,
    String? role,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? codeStatus,
    String? codeDesc,
  }) : role = role ?? 'member',
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now(),
       codeStatus = codeStatus ?? 999,
       codeDesc = codeDesc ?? '';

  factory GroupMember({
    int? id,
    required int groupId,
    _i2.Group? group,
    required _i1.UuidValue authUserId,
    _i3.AuthUser? authUser,
    String? role,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? codeStatus,
    String? codeDesc,
  }) = _GroupMemberImpl;

  factory GroupMember.fromJson(Map<String, dynamic> jsonSerialization) {
    return GroupMember(
      id: jsonSerialization['id'] as int?,
      groupId: jsonSerialization['groupId'] as int,
      group: jsonSerialization['group'] == null
          ? null
          : _i4.Protocol().deserialize<_i2.Group>(jsonSerialization['group']),
      authUserId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i4.Protocol().deserialize<_i3.AuthUser>(
              jsonSerialization['authUser'],
            ),
      role: jsonSerialization['role'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
      codeStatus: jsonSerialization['codeStatus'] as int?,
      codeDesc: jsonSerialization['codeDesc'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int groupId;

  _i2.Group? group;

  _i1.UuidValue authUserId;

  _i3.AuthUser? authUser;

  String role;

  DateTime createdAt;

  DateTime updatedAt;

  int? codeStatus;

  String? codeDesc;

  /// Returns a shallow copy of this [GroupMember]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  GroupMember copyWith({
    int? id,
    int? groupId,
    _i2.Group? group,
    _i1.UuidValue? authUserId,
    _i3.AuthUser? authUser,
    String? role,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? codeStatus,
    String? codeDesc,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GroupMember',
      if (id != null) 'id': id,
      'groupId': groupId,
      if (group != null) 'group': group?.toJson(),
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'role': role,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (codeStatus != null) 'codeStatus': codeStatus,
      if (codeDesc != null) 'codeDesc': codeDesc,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GroupMemberImpl extends GroupMember {
  _GroupMemberImpl({
    int? id,
    required int groupId,
    _i2.Group? group,
    required _i1.UuidValue authUserId,
    _i3.AuthUser? authUser,
    String? role,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? codeStatus,
    String? codeDesc,
  }) : super._(
         id: id,
         groupId: groupId,
         group: group,
         authUserId: authUserId,
         authUser: authUser,
         role: role,
         createdAt: createdAt,
         updatedAt: updatedAt,
         codeStatus: codeStatus,
         codeDesc: codeDesc,
       );

  /// Returns a shallow copy of this [GroupMember]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  GroupMember copyWith({
    Object? id = _Undefined,
    int? groupId,
    Object? group = _Undefined,
    _i1.UuidValue? authUserId,
    Object? authUser = _Undefined,
    String? role,
    DateTime? createdAt,
    DateTime? updatedAt,
    Object? codeStatus = _Undefined,
    Object? codeDesc = _Undefined,
  }) {
    return GroupMember(
      id: id is int? ? id : this.id,
      groupId: groupId ?? this.groupId,
      group: group is _i2.Group? ? group : this.group?.copyWith(),
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _i3.AuthUser?
          ? authUser
          : this.authUser?.copyWith(),
      role: role ?? this.role,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      codeStatus: codeStatus is int? ? codeStatus : this.codeStatus,
      codeDesc: codeDesc is String? ? codeDesc : this.codeDesc,
    );
  }
}

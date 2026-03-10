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
import '../models/group.dart' as _i3;
import 'package:synclinkiotapp_client/src/protocol/protocol.dart' as _i4;

abstract class Invitation implements _i1.SerializableModel {
  Invitation._({
    this.id,
    required this.token,
    required this.issuerId,
    this.issuer,
    required this.groupId,
    this.group,
    String? role,
    required this.expiresAt,
    bool? isUsed,
    int? codeStatus,
    String? codeDesc,
  }) : role = role ?? 'member',
       isUsed = isUsed ?? false,
       codeStatus = codeStatus ?? 999,
       codeDesc = codeDesc ?? '';

  factory Invitation({
    int? id,
    required String token,
    required _i1.UuidValue issuerId,
    _i2.AuthUser? issuer,
    required int groupId,
    _i3.Group? group,
    String? role,
    required DateTime expiresAt,
    bool? isUsed,
    int? codeStatus,
    String? codeDesc,
  }) = _InvitationImpl;

  factory Invitation.fromJson(Map<String, dynamic> jsonSerialization) {
    return Invitation(
      id: jsonSerialization['id'] as int?,
      token: jsonSerialization['token'] as String,
      issuerId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['issuerId'],
      ),
      issuer: jsonSerialization['issuer'] == null
          ? null
          : _i4.Protocol().deserialize<_i2.AuthUser>(
              jsonSerialization['issuer'],
            ),
      groupId: jsonSerialization['groupId'] as int,
      group: jsonSerialization['group'] == null
          ? null
          : _i4.Protocol().deserialize<_i3.Group>(jsonSerialization['group']),
      role: jsonSerialization['role'] as String?,
      expiresAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      isUsed: jsonSerialization['isUsed'] as bool?,
      codeStatus: jsonSerialization['codeStatus'] as int?,
      codeDesc: jsonSerialization['codeDesc'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String token;

  _i1.UuidValue issuerId;

  _i2.AuthUser? issuer;

  int groupId;

  _i3.Group? group;

  String role;

  DateTime expiresAt;

  bool isUsed;

  int? codeStatus;

  String? codeDesc;

  /// Returns a shallow copy of this [Invitation]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Invitation copyWith({
    int? id,
    String? token,
    _i1.UuidValue? issuerId,
    _i2.AuthUser? issuer,
    int? groupId,
    _i3.Group? group,
    String? role,
    DateTime? expiresAt,
    bool? isUsed,
    int? codeStatus,
    String? codeDesc,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Invitation',
      if (id != null) 'id': id,
      'token': token,
      'issuerId': issuerId.toJson(),
      if (issuer != null) 'issuer': issuer?.toJson(),
      'groupId': groupId,
      if (group != null) 'group': group?.toJson(),
      'role': role,
      'expiresAt': expiresAt.toJson(),
      'isUsed': isUsed,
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

class _InvitationImpl extends Invitation {
  _InvitationImpl({
    int? id,
    required String token,
    required _i1.UuidValue issuerId,
    _i2.AuthUser? issuer,
    required int groupId,
    _i3.Group? group,
    String? role,
    required DateTime expiresAt,
    bool? isUsed,
    int? codeStatus,
    String? codeDesc,
  }) : super._(
         id: id,
         token: token,
         issuerId: issuerId,
         issuer: issuer,
         groupId: groupId,
         group: group,
         role: role,
         expiresAt: expiresAt,
         isUsed: isUsed,
         codeStatus: codeStatus,
         codeDesc: codeDesc,
       );

  /// Returns a shallow copy of this [Invitation]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Invitation copyWith({
    Object? id = _Undefined,
    String? token,
    _i1.UuidValue? issuerId,
    Object? issuer = _Undefined,
    int? groupId,
    Object? group = _Undefined,
    String? role,
    DateTime? expiresAt,
    bool? isUsed,
    Object? codeStatus = _Undefined,
    Object? codeDesc = _Undefined,
  }) {
    return Invitation(
      id: id is int? ? id : this.id,
      token: token ?? this.token,
      issuerId: issuerId ?? this.issuerId,
      issuer: issuer is _i2.AuthUser? ? issuer : this.issuer?.copyWith(),
      groupId: groupId ?? this.groupId,
      group: group is _i3.Group? ? group : this.group?.copyWith(),
      role: role ?? this.role,
      expiresAt: expiresAt ?? this.expiresAt,
      isUsed: isUsed ?? this.isUsed,
      codeStatus: codeStatus is int? ? codeStatus : this.codeStatus,
      codeDesc: codeDesc is String? ? codeDesc : this.codeDesc,
    );
  }
}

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
import '../models/area.dart' as _i3;
import 'package:synclinkiotapp_client/src/protocol/protocol.dart' as _i4;

abstract class Group implements _i1.SerializableModel {
  Group._({
    this.id,
    required this.name,
    this.description,
    required this.authUserId,
    this.authUser,
    this.areas,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? codeStatus,
    String? codeDesc,
  }) : createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now(),
       codeStatus = codeStatus ?? 999,
       codeDesc = codeDesc ?? '';

  factory Group({
    int? id,
    required String name,
    String? description,
    required _i1.UuidValue authUserId,
    _i2.AuthUser? authUser,
    List<_i3.Area>? areas,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? codeStatus,
    String? codeDesc,
  }) = _GroupImpl;

  factory Group.fromJson(Map<String, dynamic> jsonSerialization) {
    return Group(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String?,
      authUserId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i4.Protocol().deserialize<_i2.AuthUser>(
              jsonSerialization['authUser'],
            ),
      areas: jsonSerialization['areas'] == null
          ? null
          : _i4.Protocol().deserialize<List<_i3.Area>>(
              jsonSerialization['areas'],
            ),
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

  String name;

  String? description;

  _i1.UuidValue authUserId;

  _i2.AuthUser? authUser;

  List<_i3.Area>? areas;

  DateTime createdAt;

  DateTime updatedAt;

  int? codeStatus;

  String? codeDesc;

  /// Returns a shallow copy of this [Group]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Group copyWith({
    int? id,
    String? name,
    String? description,
    _i1.UuidValue? authUserId,
    _i2.AuthUser? authUser,
    List<_i3.Area>? areas,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? codeStatus,
    String? codeDesc,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Group',
      if (id != null) 'id': id,
      'name': name,
      if (description != null) 'description': description,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      if (areas != null) 'areas': areas?.toJson(valueToJson: (v) => v.toJson()),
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

class _GroupImpl extends Group {
  _GroupImpl({
    int? id,
    required String name,
    String? description,
    required _i1.UuidValue authUserId,
    _i2.AuthUser? authUser,
    List<_i3.Area>? areas,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? codeStatus,
    String? codeDesc,
  }) : super._(
         id: id,
         name: name,
         description: description,
         authUserId: authUserId,
         authUser: authUser,
         areas: areas,
         createdAt: createdAt,
         updatedAt: updatedAt,
         codeStatus: codeStatus,
         codeDesc: codeDesc,
       );

  /// Returns a shallow copy of this [Group]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Group copyWith({
    Object? id = _Undefined,
    String? name,
    Object? description = _Undefined,
    _i1.UuidValue? authUserId,
    Object? authUser = _Undefined,
    Object? areas = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
    Object? codeStatus = _Undefined,
    Object? codeDesc = _Undefined,
  }) {
    return Group(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      description: description is String? ? description : this.description,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _i2.AuthUser?
          ? authUser
          : this.authUser?.copyWith(),
      areas: areas is List<_i3.Area>?
          ? areas
          : this.areas?.map((e0) => e0.copyWith()).toList(),
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      codeStatus: codeStatus is int? ? codeStatus : this.codeStatus,
      codeDesc: codeDesc is String? ? codeDesc : this.codeDesc,
    );
  }
}

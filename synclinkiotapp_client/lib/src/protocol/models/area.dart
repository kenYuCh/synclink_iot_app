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
import 'package:synclinkiotapp_client/src/protocol/protocol.dart' as _i3;

abstract class Area implements _i1.SerializableModel {
  Area._({
    this.id,
    required this.name,
    required this.groupId,
    this.group,
    this.parentId,
    DateTime? createdAt,
    int? codeStatus,
    String? codeDesc,
  }) : createdAt = createdAt ?? DateTime.now(),
       codeStatus = codeStatus ?? 999,
       codeDesc = codeDesc ?? '';

  factory Area({
    int? id,
    required String name,
    required int groupId,
    _i2.Group? group,
    int? parentId,
    DateTime? createdAt,
    int? codeStatus,
    String? codeDesc,
  }) = _AreaImpl;

  factory Area.fromJson(Map<String, dynamic> jsonSerialization) {
    return Area(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      groupId: jsonSerialization['groupId'] as int,
      group: jsonSerialization['group'] == null
          ? null
          : _i3.Protocol().deserialize<_i2.Group>(jsonSerialization['group']),
      parentId: jsonSerialization['parentId'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      codeStatus: jsonSerialization['codeStatus'] as int?,
      codeDesc: jsonSerialization['codeDesc'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  int groupId;

  _i2.Group? group;

  int? parentId;

  DateTime createdAt;

  int? codeStatus;

  String? codeDesc;

  /// Returns a shallow copy of this [Area]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Area copyWith({
    int? id,
    String? name,
    int? groupId,
    _i2.Group? group,
    int? parentId,
    DateTime? createdAt,
    int? codeStatus,
    String? codeDesc,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Area',
      if (id != null) 'id': id,
      'name': name,
      'groupId': groupId,
      if (group != null) 'group': group?.toJson(),
      if (parentId != null) 'parentId': parentId,
      'createdAt': createdAt.toJson(),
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

class _AreaImpl extends Area {
  _AreaImpl({
    int? id,
    required String name,
    required int groupId,
    _i2.Group? group,
    int? parentId,
    DateTime? createdAt,
    int? codeStatus,
    String? codeDesc,
  }) : super._(
         id: id,
         name: name,
         groupId: groupId,
         group: group,
         parentId: parentId,
         createdAt: createdAt,
         codeStatus: codeStatus,
         codeDesc: codeDesc,
       );

  /// Returns a shallow copy of this [Area]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Area copyWith({
    Object? id = _Undefined,
    String? name,
    int? groupId,
    Object? group = _Undefined,
    Object? parentId = _Undefined,
    DateTime? createdAt,
    Object? codeStatus = _Undefined,
    Object? codeDesc = _Undefined,
  }) {
    return Area(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      groupId: groupId ?? this.groupId,
      group: group is _i2.Group? ? group : this.group?.copyWith(),
      parentId: parentId is int? ? parentId : this.parentId,
      createdAt: createdAt ?? this.createdAt,
      codeStatus: codeStatus is int? ? codeStatus : this.codeStatus,
      codeDesc: codeDesc is String? ? codeDesc : this.codeDesc,
    );
  }
}

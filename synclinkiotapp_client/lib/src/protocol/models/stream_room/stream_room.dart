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

abstract class StreamRoom implements _i1.SerializableModel {
  StreamRoom._({
    this.id,
    this.name,
    required this.secretKey,
    required this.creatorId,
    this.creator,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory StreamRoom({
    int? id,
    String? name,
    required String secretKey,
    required _i1.UuidValue creatorId,
    _i2.AuthUser? creator,
    DateTime? createdAt,
  }) = _StreamRoomImpl;

  factory StreamRoom.fromJson(Map<String, dynamic> jsonSerialization) {
    return StreamRoom(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String?,
      secretKey: jsonSerialization['secretKey'] as String,
      creatorId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['creatorId'],
      ),
      creator: jsonSerialization['creator'] == null
          ? null
          : _i3.Protocol().deserialize<_i2.AuthUser>(
              jsonSerialization['creator'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String? name;

  String secretKey;

  _i1.UuidValue creatorId;

  _i2.AuthUser? creator;

  DateTime createdAt;

  /// Returns a shallow copy of this [StreamRoom]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  StreamRoom copyWith({
    int? id,
    String? name,
    String? secretKey,
    _i1.UuidValue? creatorId,
    _i2.AuthUser? creator,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StreamRoom',
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      'secretKey': secretKey,
      'creatorId': creatorId.toJson(),
      if (creator != null) 'creator': creator?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StreamRoomImpl extends StreamRoom {
  _StreamRoomImpl({
    int? id,
    String? name,
    required String secretKey,
    required _i1.UuidValue creatorId,
    _i2.AuthUser? creator,
    DateTime? createdAt,
  }) : super._(
         id: id,
         name: name,
         secretKey: secretKey,
         creatorId: creatorId,
         creator: creator,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [StreamRoom]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  StreamRoom copyWith({
    Object? id = _Undefined,
    Object? name = _Undefined,
    String? secretKey,
    _i1.UuidValue? creatorId,
    Object? creator = _Undefined,
    DateTime? createdAt,
  }) {
    return StreamRoom(
      id: id is int? ? id : this.id,
      name: name is String? ? name : this.name,
      secretKey: secretKey ?? this.secretKey,
      creatorId: creatorId ?? this.creatorId,
      creator: creator is _i2.AuthUser? ? creator : this.creator?.copyWith(),
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

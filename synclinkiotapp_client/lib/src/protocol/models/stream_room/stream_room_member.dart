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
import '../../models/stream_room/stream_room.dart' as _i2;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i3;
import 'package:synclinkiotapp_client/src/protocol/protocol.dart' as _i4;

abstract class StreamRoomMember implements _i1.SerializableModel {
  StreamRoomMember._({
    this.id,
    required this.roomId,
    this.room,
    required this.memberId,
    this.member,
    String? status,
    DateTime? joinedAt,
  }) : status = status ?? 'active',
       joinedAt = joinedAt ?? DateTime.now();

  factory StreamRoomMember({
    int? id,
    required int roomId,
    _i2.StreamRoom? room,
    required _i1.UuidValue memberId,
    _i3.AuthUser? member,
    String? status,
    DateTime? joinedAt,
  }) = _StreamRoomMemberImpl;

  factory StreamRoomMember.fromJson(Map<String, dynamic> jsonSerialization) {
    return StreamRoomMember(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      room: jsonSerialization['room'] == null
          ? null
          : _i4.Protocol().deserialize<_i2.StreamRoom>(
              jsonSerialization['room'],
            ),
      memberId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['memberId'],
      ),
      member: jsonSerialization['member'] == null
          ? null
          : _i4.Protocol().deserialize<_i3.AuthUser>(
              jsonSerialization['member'],
            ),
      status: jsonSerialization['status'] as String?,
      joinedAt: jsonSerialization['joinedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['joinedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int roomId;

  _i2.StreamRoom? room;

  _i1.UuidValue memberId;

  _i3.AuthUser? member;

  String status;

  DateTime joinedAt;

  /// Returns a shallow copy of this [StreamRoomMember]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  StreamRoomMember copyWith({
    int? id,
    int? roomId,
    _i2.StreamRoom? room,
    _i1.UuidValue? memberId,
    _i3.AuthUser? member,
    String? status,
    DateTime? joinedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StreamRoomMember',
      if (id != null) 'id': id,
      'roomId': roomId,
      if (room != null) 'room': room?.toJson(),
      'memberId': memberId.toJson(),
      if (member != null) 'member': member?.toJson(),
      'status': status,
      'joinedAt': joinedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StreamRoomMemberImpl extends StreamRoomMember {
  _StreamRoomMemberImpl({
    int? id,
    required int roomId,
    _i2.StreamRoom? room,
    required _i1.UuidValue memberId,
    _i3.AuthUser? member,
    String? status,
    DateTime? joinedAt,
  }) : super._(
         id: id,
         roomId: roomId,
         room: room,
         memberId: memberId,
         member: member,
         status: status,
         joinedAt: joinedAt,
       );

  /// Returns a shallow copy of this [StreamRoomMember]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  StreamRoomMember copyWith({
    Object? id = _Undefined,
    int? roomId,
    Object? room = _Undefined,
    _i1.UuidValue? memberId,
    Object? member = _Undefined,
    String? status,
    DateTime? joinedAt,
  }) {
    return StreamRoomMember(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      room: room is _i2.StreamRoom? ? room : this.room?.copyWith(),
      memberId: memberId ?? this.memberId,
      member: member is _i3.AuthUser? ? member : this.member?.copyWith(),
      status: status ?? this.status,
      joinedAt: joinedAt ?? this.joinedAt,
    );
  }
}

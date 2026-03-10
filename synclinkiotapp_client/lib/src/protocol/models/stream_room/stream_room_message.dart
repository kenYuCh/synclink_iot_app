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
import '../../models/file/stored_file.dart' as _i4;
import 'package:synclinkiotapp_client/src/protocol/protocol.dart' as _i5;

abstract class StreamRoomMessage implements _i1.SerializableModel {
  StreamRoomMessage._({
    this.id,
    required this.roomId,
    this.room,
    required this.senderId,
    this.sender,
    required this.content,
    required this.fileId,
    this.file,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory StreamRoomMessage({
    int? id,
    required int roomId,
    _i2.StreamRoom? room,
    required _i1.UuidValue senderId,
    _i3.AuthUser? sender,
    required String content,
    required int fileId,
    _i4.StoredFile? file,
    DateTime? createdAt,
  }) = _StreamRoomMessageImpl;

  factory StreamRoomMessage.fromJson(Map<String, dynamic> jsonSerialization) {
    return StreamRoomMessage(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      room: jsonSerialization['room'] == null
          ? null
          : _i5.Protocol().deserialize<_i2.StreamRoom>(
              jsonSerialization['room'],
            ),
      senderId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['senderId'],
      ),
      sender: jsonSerialization['sender'] == null
          ? null
          : _i5.Protocol().deserialize<_i3.AuthUser>(
              jsonSerialization['sender'],
            ),
      content: jsonSerialization['content'] as String,
      fileId: jsonSerialization['fileId'] as int,
      file: jsonSerialization['file'] == null
          ? null
          : _i5.Protocol().deserialize<_i4.StoredFile>(
              jsonSerialization['file'],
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

  int roomId;

  _i2.StreamRoom? room;

  _i1.UuidValue senderId;

  _i3.AuthUser? sender;

  String content;

  int fileId;

  _i4.StoredFile? file;

  DateTime createdAt;

  /// Returns a shallow copy of this [StreamRoomMessage]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  StreamRoomMessage copyWith({
    int? id,
    int? roomId,
    _i2.StreamRoom? room,
    _i1.UuidValue? senderId,
    _i3.AuthUser? sender,
    String? content,
    int? fileId,
    _i4.StoredFile? file,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StreamRoomMessage',
      if (id != null) 'id': id,
      'roomId': roomId,
      if (room != null) 'room': room?.toJson(),
      'senderId': senderId.toJson(),
      if (sender != null) 'sender': sender?.toJson(),
      'content': content,
      'fileId': fileId,
      if (file != null) 'file': file?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StreamRoomMessageImpl extends StreamRoomMessage {
  _StreamRoomMessageImpl({
    int? id,
    required int roomId,
    _i2.StreamRoom? room,
    required _i1.UuidValue senderId,
    _i3.AuthUser? sender,
    required String content,
    required int fileId,
    _i4.StoredFile? file,
    DateTime? createdAt,
  }) : super._(
         id: id,
         roomId: roomId,
         room: room,
         senderId: senderId,
         sender: sender,
         content: content,
         fileId: fileId,
         file: file,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [StreamRoomMessage]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  StreamRoomMessage copyWith({
    Object? id = _Undefined,
    int? roomId,
    Object? room = _Undefined,
    _i1.UuidValue? senderId,
    Object? sender = _Undefined,
    String? content,
    int? fileId,
    Object? file = _Undefined,
    DateTime? createdAt,
  }) {
    return StreamRoomMessage(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      room: room is _i2.StreamRoom? ? room : this.room?.copyWith(),
      senderId: senderId ?? this.senderId,
      sender: sender is _i3.AuthUser? ? sender : this.sender?.copyWith(),
      content: content ?? this.content,
      fileId: fileId ?? this.fileId,
      file: file is _i4.StoredFile? ? file : this.file?.copyWith(),
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

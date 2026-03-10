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

abstract class StoredFile implements _i1.SerializableModel {
  StoredFile._({
    this.id,
    required this.filename,
    required this.contentType,
    required this.storagePath,
    required this.sizeBytes,
    required this.uploadedById,
    this.uploadedBy,
    this.roomId,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory StoredFile({
    int? id,
    required String filename,
    required String contentType,
    required String storagePath,
    required int sizeBytes,
    required _i1.UuidValue uploadedById,
    _i2.AuthUser? uploadedBy,
    int? roomId,
    DateTime? createdAt,
  }) = _StoredFileImpl;

  factory StoredFile.fromJson(Map<String, dynamic> jsonSerialization) {
    return StoredFile(
      id: jsonSerialization['id'] as int?,
      filename: jsonSerialization['filename'] as String,
      contentType: jsonSerialization['contentType'] as String,
      storagePath: jsonSerialization['storagePath'] as String,
      sizeBytes: jsonSerialization['sizeBytes'] as int,
      uploadedById: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['uploadedById'],
      ),
      uploadedBy: jsonSerialization['uploadedBy'] == null
          ? null
          : _i3.Protocol().deserialize<_i2.AuthUser>(
              jsonSerialization['uploadedBy'],
            ),
      roomId: jsonSerialization['roomId'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String filename;

  String contentType;

  String storagePath;

  int sizeBytes;

  _i1.UuidValue uploadedById;

  _i2.AuthUser? uploadedBy;

  int? roomId;

  DateTime createdAt;

  /// Returns a shallow copy of this [StoredFile]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  StoredFile copyWith({
    int? id,
    String? filename,
    String? contentType,
    String? storagePath,
    int? sizeBytes,
    _i1.UuidValue? uploadedById,
    _i2.AuthUser? uploadedBy,
    int? roomId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StoredFile',
      if (id != null) 'id': id,
      'filename': filename,
      'contentType': contentType,
      'storagePath': storagePath,
      'sizeBytes': sizeBytes,
      'uploadedById': uploadedById.toJson(),
      if (uploadedBy != null) 'uploadedBy': uploadedBy?.toJson(),
      if (roomId != null) 'roomId': roomId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StoredFileImpl extends StoredFile {
  _StoredFileImpl({
    int? id,
    required String filename,
    required String contentType,
    required String storagePath,
    required int sizeBytes,
    required _i1.UuidValue uploadedById,
    _i2.AuthUser? uploadedBy,
    int? roomId,
    DateTime? createdAt,
  }) : super._(
         id: id,
         filename: filename,
         contentType: contentType,
         storagePath: storagePath,
         sizeBytes: sizeBytes,
         uploadedById: uploadedById,
         uploadedBy: uploadedBy,
         roomId: roomId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [StoredFile]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  StoredFile copyWith({
    Object? id = _Undefined,
    String? filename,
    String? contentType,
    String? storagePath,
    int? sizeBytes,
    _i1.UuidValue? uploadedById,
    Object? uploadedBy = _Undefined,
    Object? roomId = _Undefined,
    DateTime? createdAt,
  }) {
    return StoredFile(
      id: id is int? ? id : this.id,
      filename: filename ?? this.filename,
      contentType: contentType ?? this.contentType,
      storagePath: storagePath ?? this.storagePath,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      uploadedById: uploadedById ?? this.uploadedById,
      uploadedBy: uploadedBy is _i2.AuthUser?
          ? uploadedBy
          : this.uploadedBy?.copyWith(),
      roomId: roomId is int? ? roomId : this.roomId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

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
import '../test_model/b_model.dart' as _i2;
import 'package:synclinkiotapp_client/src/protocol/protocol.dart' as _i3;

abstract class AModel implements _i1.SerializableModel {
  AModel._({
    this.id,
    required this.name,
    required this.bModelId,
    this.bModel,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory AModel({
    int? id,
    required String name,
    required int bModelId,
    _i2.BModel? bModel,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _AModelImpl;

  factory AModel.fromJson(Map<String, dynamic> jsonSerialization) {
    return AModel(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      bModelId: jsonSerialization['bModelId'] as int,
      bModel: jsonSerialization['bModel'] == null
          ? null
          : _i3.Protocol().deserialize<_i2.BModel>(jsonSerialization['bModel']),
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

  String name;

  int bModelId;

  _i2.BModel? bModel;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [AModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  AModel copyWith({
    int? id,
    String? name,
    int? bModelId,
    _i2.BModel? bModel,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AModel',
      if (id != null) 'id': id,
      'name': name,
      'bModelId': bModelId,
      if (bModel != null) 'bModel': bModel?.toJson(),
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

class _AModelImpl extends AModel {
  _AModelImpl({
    int? id,
    required String name,
    required int bModelId,
    _i2.BModel? bModel,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         name: name,
         bModelId: bModelId,
         bModel: bModel,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [AModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  AModel copyWith({
    Object? id = _Undefined,
    String? name,
    int? bModelId,
    Object? bModel = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return AModel(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      bModelId: bModelId ?? this.bModelId,
      bModel: bModel is _i2.BModel? ? bModel : this.bModel?.copyWith(),
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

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
import 'package:serverpod/serverpod.dart' as _i1;

abstract class RestPasswordModel
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  RestPasswordModel._({
    required this.oldPassword,
    required this.newPassword,
    required this.confirmPassword,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory RestPasswordModel({
    required String oldPassword,
    required String newPassword,
    required String confirmPassword,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _RestPasswordModelImpl;

  factory RestPasswordModel.fromJson(Map<String, dynamic> jsonSerialization) {
    return RestPasswordModel(
      oldPassword: jsonSerialization['oldPassword'] as String,
      newPassword: jsonSerialization['newPassword'] as String,
      confirmPassword: jsonSerialization['confirmPassword'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  String oldPassword;

  String newPassword;

  String confirmPassword;

  DateTime? createdAt;

  DateTime? updatedAt;

  /// Returns a shallow copy of this [RestPasswordModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  RestPasswordModel copyWith({
    String? oldPassword,
    String? newPassword,
    String? confirmPassword,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RestPasswordModel',
      'oldPassword': oldPassword,
      'newPassword': newPassword,
      'confirmPassword': confirmPassword,
      if (createdAt != null) 'createdAt': createdAt?.toJson(),
      if (updatedAt != null) 'updatedAt': updatedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RestPasswordModel',
      'oldPassword': oldPassword,
      'newPassword': newPassword,
      'confirmPassword': confirmPassword,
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

class _RestPasswordModelImpl extends RestPasswordModel {
  _RestPasswordModelImpl({
    required String oldPassword,
    required String newPassword,
    required String confirmPassword,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         oldPassword: oldPassword,
         newPassword: newPassword,
         confirmPassword: confirmPassword,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [RestPasswordModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  RestPasswordModel copyWith({
    String? oldPassword,
    String? newPassword,
    String? confirmPassword,
    Object? createdAt = _Undefined,
    Object? updatedAt = _Undefined,
  }) {
    return RestPasswordModel(
      oldPassword: oldPassword ?? this.oldPassword,
      newPassword: newPassword ?? this.newPassword,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      createdAt: createdAt is DateTime? ? createdAt : this.createdAt,
      updatedAt: updatedAt is DateTime? ? updatedAt : this.updatedAt,
    );
  }
}

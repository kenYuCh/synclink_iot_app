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

abstract class ThemeModel
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  ThemeModel._({
    required this.isDarkMode,
    required this.fontSize,
    required this.fontFamily,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory ThemeModel({
    required bool isDarkMode,
    required int fontSize,
    required String fontFamily,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ThemeModelImpl;

  factory ThemeModel.fromJson(Map<String, dynamic> jsonSerialization) {
    return ThemeModel(
      isDarkMode: jsonSerialization['isDarkMode'] as bool,
      fontSize: jsonSerialization['fontSize'] as int,
      fontFamily: jsonSerialization['fontFamily'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  bool isDarkMode;

  int fontSize;

  String fontFamily;

  DateTime? createdAt;

  DateTime? updatedAt;

  /// Returns a shallow copy of this [ThemeModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ThemeModel copyWith({
    bool? isDarkMode,
    int? fontSize,
    String? fontFamily,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ThemeModel',
      'isDarkMode': isDarkMode,
      'fontSize': fontSize,
      'fontFamily': fontFamily,
      if (createdAt != null) 'createdAt': createdAt?.toJson(),
      if (updatedAt != null) 'updatedAt': updatedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ThemeModel',
      'isDarkMode': isDarkMode,
      'fontSize': fontSize,
      'fontFamily': fontFamily,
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

class _ThemeModelImpl extends ThemeModel {
  _ThemeModelImpl({
    required bool isDarkMode,
    required int fontSize,
    required String fontFamily,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         isDarkMode: isDarkMode,
         fontSize: fontSize,
         fontFamily: fontFamily,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ThemeModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ThemeModel copyWith({
    bool? isDarkMode,
    int? fontSize,
    String? fontFamily,
    Object? createdAt = _Undefined,
    Object? updatedAt = _Undefined,
  }) {
    return ThemeModel(
      isDarkMode: isDarkMode ?? this.isDarkMode,
      fontSize: fontSize ?? this.fontSize,
      fontFamily: fontFamily ?? this.fontFamily,
      createdAt: createdAt is DateTime? ? createdAt : this.createdAt,
      updatedAt: updatedAt is DateTime? ? updatedAt : this.updatedAt,
    );
  }
}

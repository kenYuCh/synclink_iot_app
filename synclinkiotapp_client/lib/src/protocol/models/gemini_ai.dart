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

/// Our AI generated
abstract class GeminiAiModel implements _i1.SerializableModel {
  GeminiAiModel._({
    this.id,
    required this.author,
    required this.authUserId,
    this.authUser,
    required this.text,
    required this.date,
    required this.ingredients,
  });

  factory GeminiAiModel({
    int? id,
    required String author,
    required _i1.UuidValue authUserId,
    _i2.AuthUser? authUser,
    required String text,
    required DateTime date,
    required String ingredients,
  }) = _GeminiAiModelImpl;

  factory GeminiAiModel.fromJson(Map<String, dynamic> jsonSerialization) {
    return GeminiAiModel(
      id: jsonSerialization['id'] as int?,
      author: jsonSerialization['author'] as String,
      authUserId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i3.Protocol().deserialize<_i2.AuthUser>(
              jsonSerialization['authUser'],
            ),
      text: jsonSerialization['text'] as String,
      date: _i1.DateTimeJsonExtension.fromJson(jsonSerialization['date']),
      ingredients: jsonSerialization['ingredients'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// The author of the recipe
  String author;

  _i1.UuidValue authUserId;

  _i2.AuthUser? authUser;

  /// The recipe text (answer)
  String text;

  /// The date the recipe was created
  DateTime date;

  /// The ingredients the user has passed in (ask)
  String ingredients;

  /// Returns a shallow copy of this [GeminiAiModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  GeminiAiModel copyWith({
    int? id,
    String? author,
    _i1.UuidValue? authUserId,
    _i2.AuthUser? authUser,
    String? text,
    DateTime? date,
    String? ingredients,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GeminiAiModel',
      if (id != null) 'id': id,
      'author': author,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'text': text,
      'date': date.toJson(),
      'ingredients': ingredients,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GeminiAiModelImpl extends GeminiAiModel {
  _GeminiAiModelImpl({
    int? id,
    required String author,
    required _i1.UuidValue authUserId,
    _i2.AuthUser? authUser,
    required String text,
    required DateTime date,
    required String ingredients,
  }) : super._(
         id: id,
         author: author,
         authUserId: authUserId,
         authUser: authUser,
         text: text,
         date: date,
         ingredients: ingredients,
       );

  /// Returns a shallow copy of this [GeminiAiModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  GeminiAiModel copyWith({
    Object? id = _Undefined,
    String? author,
    _i1.UuidValue? authUserId,
    Object? authUser = _Undefined,
    String? text,
    DateTime? date,
    String? ingredients,
  }) {
    return GeminiAiModel(
      id: id is int? ? id : this.id,
      author: author ?? this.author,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _i2.AuthUser?
          ? authUser
          : this.authUser?.copyWith(),
      text: text ?? this.text,
      date: date ?? this.date,
      ingredients: ingredients ?? this.ingredients,
    );
  }
}

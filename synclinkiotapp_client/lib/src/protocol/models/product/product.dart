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
import '../../models/device/device_feature.dart' as _i2;
import 'package:synclinkiotapp_client/src/protocol/protocol.dart' as _i3;

abstract class Product implements _i1.SerializableModel {
  Product._({
    this.id,
    required this.model,
    required this.name,
    this.description,
    this.iconUrl,
    this.defaultFeatures,
    bool? isUsed,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : isUsed = isUsed ?? true,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Product({
    int? id,
    required String model,
    required String name,
    String? description,
    String? iconUrl,
    List<_i2.DeviceFeatureName>? defaultFeatures,
    bool? isUsed,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ProductImpl;

  factory Product.fromJson(Map<String, dynamic> jsonSerialization) {
    return Product(
      id: jsonSerialization['id'] as int?,
      model: jsonSerialization['model'] as String,
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String?,
      iconUrl: jsonSerialization['iconUrl'] as String?,
      defaultFeatures: jsonSerialization['defaultFeatures'] == null
          ? null
          : _i3.Protocol().deserialize<List<_i2.DeviceFeatureName>>(
              jsonSerialization['defaultFeatures'],
            ),
      isUsed: jsonSerialization['isUsed'] as bool?,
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

  String model;

  String name;

  String? description;

  String? iconUrl;

  List<_i2.DeviceFeatureName>? defaultFeatures;

  bool isUsed;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Product]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Product copyWith({
    int? id,
    String? model,
    String? name,
    String? description,
    String? iconUrl,
    List<_i2.DeviceFeatureName>? defaultFeatures,
    bool? isUsed,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Product',
      if (id != null) 'id': id,
      'model': model,
      'name': name,
      if (description != null) 'description': description,
      if (iconUrl != null) 'iconUrl': iconUrl,
      if (defaultFeatures != null)
        'defaultFeatures': defaultFeatures?.toJson(
          valueToJson: (v) => v.toJson(),
        ),
      'isUsed': isUsed,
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

class _ProductImpl extends Product {
  _ProductImpl({
    int? id,
    required String model,
    required String name,
    String? description,
    String? iconUrl,
    List<_i2.DeviceFeatureName>? defaultFeatures,
    bool? isUsed,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         model: model,
         name: name,
         description: description,
         iconUrl: iconUrl,
         defaultFeatures: defaultFeatures,
         isUsed: isUsed,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Product]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Product copyWith({
    Object? id = _Undefined,
    String? model,
    String? name,
    Object? description = _Undefined,
    Object? iconUrl = _Undefined,
    Object? defaultFeatures = _Undefined,
    bool? isUsed,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Product(
      id: id is int? ? id : this.id,
      model: model ?? this.model,
      name: name ?? this.name,
      description: description is String? ? description : this.description,
      iconUrl: iconUrl is String? ? iconUrl : this.iconUrl,
      defaultFeatures: defaultFeatures is List<_i2.DeviceFeatureName>?
          ? defaultFeatures
          : this.defaultFeatures?.map((e0) => e0.copyWith()).toList(),
      isUsed: isUsed ?? this.isUsed,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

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

abstract class SubscriptionPlan implements _i1.SerializableModel {
  SubscriptionPlan._({
    this.id,
    required this.name,
    required this.maxMembers,
    required this.basePointLimit,
    required this.extraPointPrice,
    this.features,
  });

  factory SubscriptionPlan({
    int? id,
    required String name,
    required int maxMembers,
    required int basePointLimit,
    required double extraPointPrice,
    String? features,
  }) = _SubscriptionPlanImpl;

  factory SubscriptionPlan.fromJson(Map<String, dynamic> jsonSerialization) {
    return SubscriptionPlan(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      maxMembers: jsonSerialization['maxMembers'] as int,
      basePointLimit: jsonSerialization['basePointLimit'] as int,
      extraPointPrice: (jsonSerialization['extraPointPrice'] as num).toDouble(),
      features: jsonSerialization['features'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  int maxMembers;

  int basePointLimit;

  double extraPointPrice;

  String? features;

  /// Returns a shallow copy of this [SubscriptionPlan]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  SubscriptionPlan copyWith({
    int? id,
    String? name,
    int? maxMembers,
    int? basePointLimit,
    double? extraPointPrice,
    String? features,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SubscriptionPlan',
      if (id != null) 'id': id,
      'name': name,
      'maxMembers': maxMembers,
      'basePointLimit': basePointLimit,
      'extraPointPrice': extraPointPrice,
      if (features != null) 'features': features,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SubscriptionPlanImpl extends SubscriptionPlan {
  _SubscriptionPlanImpl({
    int? id,
    required String name,
    required int maxMembers,
    required int basePointLimit,
    required double extraPointPrice,
    String? features,
  }) : super._(
         id: id,
         name: name,
         maxMembers: maxMembers,
         basePointLimit: basePointLimit,
         extraPointPrice: extraPointPrice,
         features: features,
       );

  /// Returns a shallow copy of this [SubscriptionPlan]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  SubscriptionPlan copyWith({
    Object? id = _Undefined,
    String? name,
    int? maxMembers,
    int? basePointLimit,
    double? extraPointPrice,
    Object? features = _Undefined,
  }) {
    return SubscriptionPlan(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      maxMembers: maxMembers ?? this.maxMembers,
      basePointLimit: basePointLimit ?? this.basePointLimit,
      extraPointPrice: extraPointPrice ?? this.extraPointPrice,
      features: features is String? ? features : this.features,
    );
  }
}

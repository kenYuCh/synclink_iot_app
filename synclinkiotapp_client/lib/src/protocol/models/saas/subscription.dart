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
import '../../models/saas/subscription_plan.dart' as _i2;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i3;
import 'package:synclinkiotapp_client/src/protocol/protocol.dart' as _i4;

abstract class Subscription implements _i1.SerializableModel {
  Subscription._({
    this.id,
    required this.planId,
    this.plan,
    required this.authUserId,
    this.authUser,
    required this.startDate,
    required this.endDate,
    required this.status,
    int? extraPointCount,
  }) : extraPointCount = extraPointCount ?? 0;

  factory Subscription({
    int? id,
    required int planId,
    _i2.SubscriptionPlan? plan,
    required _i1.UuidValue authUserId,
    _i3.AuthUser? authUser,
    required DateTime startDate,
    required DateTime endDate,
    required String status,
    int? extraPointCount,
  }) = _SubscriptionImpl;

  factory Subscription.fromJson(Map<String, dynamic> jsonSerialization) {
    return Subscription(
      id: jsonSerialization['id'] as int?,
      planId: jsonSerialization['planId'] as int,
      plan: jsonSerialization['plan'] == null
          ? null
          : _i4.Protocol().deserialize<_i2.SubscriptionPlan>(
              jsonSerialization['plan'],
            ),
      authUserId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i4.Protocol().deserialize<_i3.AuthUser>(
              jsonSerialization['authUser'],
            ),
      startDate: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['startDate'],
      ),
      endDate: _i1.DateTimeJsonExtension.fromJson(jsonSerialization['endDate']),
      status: jsonSerialization['status'] as String,
      extraPointCount: jsonSerialization['extraPointCount'] as int?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int planId;

  _i2.SubscriptionPlan? plan;

  _i1.UuidValue authUserId;

  _i3.AuthUser? authUser;

  DateTime startDate;

  DateTime endDate;

  String status;

  int extraPointCount;

  /// Returns a shallow copy of this [Subscription]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Subscription copyWith({
    int? id,
    int? planId,
    _i2.SubscriptionPlan? plan,
    _i1.UuidValue? authUserId,
    _i3.AuthUser? authUser,
    DateTime? startDate,
    DateTime? endDate,
    String? status,
    int? extraPointCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Subscription',
      if (id != null) 'id': id,
      'planId': planId,
      if (plan != null) 'plan': plan?.toJson(),
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'startDate': startDate.toJson(),
      'endDate': endDate.toJson(),
      'status': status,
      'extraPointCount': extraPointCount,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SubscriptionImpl extends Subscription {
  _SubscriptionImpl({
    int? id,
    required int planId,
    _i2.SubscriptionPlan? plan,
    required _i1.UuidValue authUserId,
    _i3.AuthUser? authUser,
    required DateTime startDate,
    required DateTime endDate,
    required String status,
    int? extraPointCount,
  }) : super._(
         id: id,
         planId: planId,
         plan: plan,
         authUserId: authUserId,
         authUser: authUser,
         startDate: startDate,
         endDate: endDate,
         status: status,
         extraPointCount: extraPointCount,
       );

  /// Returns a shallow copy of this [Subscription]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Subscription copyWith({
    Object? id = _Undefined,
    int? planId,
    Object? plan = _Undefined,
    _i1.UuidValue? authUserId,
    Object? authUser = _Undefined,
    DateTime? startDate,
    DateTime? endDate,
    String? status,
    int? extraPointCount,
  }) {
    return Subscription(
      id: id is int? ? id : this.id,
      planId: planId ?? this.planId,
      plan: plan is _i2.SubscriptionPlan? ? plan : this.plan?.copyWith(),
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _i3.AuthUser?
          ? authUser
          : this.authUser?.copyWith(),
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      status: status ?? this.status,
      extraPointCount: extraPointCount ?? this.extraPointCount,
    );
  }
}

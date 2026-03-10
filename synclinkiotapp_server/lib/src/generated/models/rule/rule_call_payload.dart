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

abstract class RuleCallPayload
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  RuleCallPayload._({this.ruleId});

  factory RuleCallPayload({int? ruleId}) = _RuleCallPayloadImpl;

  factory RuleCallPayload.fromJson(Map<String, dynamic> jsonSerialization) {
    return RuleCallPayload(ruleId: jsonSerialization['ruleId'] as int?);
  }

  int? ruleId;

  /// Returns a shallow copy of this [RuleCallPayload]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  RuleCallPayload copyWith({int? ruleId});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RuleCallPayload',
      if (ruleId != null) 'ruleId': ruleId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RuleCallPayload',
      if (ruleId != null) 'ruleId': ruleId,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RuleCallPayloadImpl extends RuleCallPayload {
  _RuleCallPayloadImpl({int? ruleId}) : super._(ruleId: ruleId);

  /// Returns a shallow copy of this [RuleCallPayload]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  RuleCallPayload copyWith({Object? ruleId = _Undefined}) {
    return RuleCallPayload(ruleId: ruleId is int? ? ruleId : this.ruleId);
  }
}

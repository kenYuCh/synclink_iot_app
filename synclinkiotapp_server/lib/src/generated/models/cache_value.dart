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

abstract class CacheValue
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  CacheValue._({
    this.boolValue,
    this.stringValue,
    this.intValue,
  });

  factory CacheValue({
    bool? boolValue,
    String? stringValue,
    int? intValue,
  }) = _CacheValueImpl;

  factory CacheValue.fromJson(Map<String, dynamic> jsonSerialization) {
    return CacheValue(
      boolValue: jsonSerialization['boolValue'] as bool?,
      stringValue: jsonSerialization['stringValue'] as String?,
      intValue: jsonSerialization['intValue'] as int?,
    );
  }

  bool? boolValue;

  String? stringValue;

  int? intValue;

  /// Returns a shallow copy of this [CacheValue]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  CacheValue copyWith({
    bool? boolValue,
    String? stringValue,
    int? intValue,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CacheValue',
      if (boolValue != null) 'boolValue': boolValue,
      if (stringValue != null) 'stringValue': stringValue,
      if (intValue != null) 'intValue': intValue,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CacheValue',
      if (boolValue != null) 'boolValue': boolValue,
      if (stringValue != null) 'stringValue': stringValue,
      if (intValue != null) 'intValue': intValue,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CacheValueImpl extends CacheValue {
  _CacheValueImpl({
    bool? boolValue,
    String? stringValue,
    int? intValue,
  }) : super._(
         boolValue: boolValue,
         stringValue: stringValue,
         intValue: intValue,
       );

  /// Returns a shallow copy of this [CacheValue]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  CacheValue copyWith({
    Object? boolValue = _Undefined,
    Object? stringValue = _Undefined,
    Object? intValue = _Undefined,
  }) {
    return CacheValue(
      boolValue: boolValue is bool? ? boolValue : this.boolValue,
      stringValue: stringValue is String? ? stringValue : this.stringValue,
      intValue: intValue is int? ? intValue : this.intValue,
    );
  }
}

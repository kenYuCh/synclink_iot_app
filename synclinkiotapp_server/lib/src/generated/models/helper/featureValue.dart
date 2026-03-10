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

abstract class FeatureValue
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  FeatureValue._({
    String? name,
    String? value,
  }) : name = name ?? '',
       value = value ?? '';

  factory FeatureValue({
    String? name,
    String? value,
  }) = _FeatureValueImpl;

  factory FeatureValue.fromJson(Map<String, dynamic> jsonSerialization) {
    return FeatureValue(
      name: jsonSerialization['name'] as String?,
      value: jsonSerialization['value'] as String?,
    );
  }

  String name;

  String value;

  /// Returns a shallow copy of this [FeatureValue]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  FeatureValue copyWith({
    String? name,
    String? value,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FeatureValue',
      'name': name,
      'value': value,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FeatureValue',
      'name': name,
      'value': value,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _FeatureValueImpl extends FeatureValue {
  _FeatureValueImpl({
    String? name,
    String? value,
  }) : super._(
         name: name,
         value: value,
       );

  /// Returns a shallow copy of this [FeatureValue]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  FeatureValue copyWith({
    String? name,
    String? value,
  }) {
    return FeatureValue(
      name: name ?? this.name,
      value: value ?? this.value,
    );
  }
}

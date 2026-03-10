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
import '../../../models/rule/threshold_operator.dart' as _i2;

abstract class ThresholdOperatorOption
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  ThresholdOperatorOption._({
    required this.op,
    required this.label,
  });

  factory ThresholdOperatorOption({
    required _i2.ThresholdOperator op,
    required String label,
  }) = _ThresholdOperatorOptionImpl;

  factory ThresholdOperatorOption.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ThresholdOperatorOption(
      op: _i2.ThresholdOperator.fromJson((jsonSerialization['op'] as String)),
      label: jsonSerialization['label'] as String,
    );
  }

  _i2.ThresholdOperator op;

  String label;

  /// Returns a shallow copy of this [ThresholdOperatorOption]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ThresholdOperatorOption copyWith({
    _i2.ThresholdOperator? op,
    String? label,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ThresholdOperatorOption',
      'op': op.toJson(),
      'label': label,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ThresholdOperatorOption',
      'op': op.toJson(),
      'label': label,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _ThresholdOperatorOptionImpl extends ThresholdOperatorOption {
  _ThresholdOperatorOptionImpl({
    required _i2.ThresholdOperator op,
    required String label,
  }) : super._(
         op: op,
         label: label,
       );

  /// Returns a shallow copy of this [ThresholdOperatorOption]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ThresholdOperatorOption copyWith({
    _i2.ThresholdOperator? op,
    String? label,
  }) {
    return ThresholdOperatorOption(
      op: op ?? this.op,
      label: label ?? this.label,
    );
  }
}

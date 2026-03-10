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

enum ThresholdOperator implements _i1.SerializableModel {
  greaterThan,
  greaterThanOrEqual,
  lessThan,
  lessThanOrEqual,
  equal,
  between,
  outside;

  static ThresholdOperator fromJson(String name) {
    switch (name) {
      case 'greaterThan':
        return ThresholdOperator.greaterThan;
      case 'greaterThanOrEqual':
        return ThresholdOperator.greaterThanOrEqual;
      case 'lessThan':
        return ThresholdOperator.lessThan;
      case 'lessThanOrEqual':
        return ThresholdOperator.lessThanOrEqual;
      case 'equal':
        return ThresholdOperator.equal;
      case 'between':
        return ThresholdOperator.between;
      case 'outside':
        return ThresholdOperator.outside;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "ThresholdOperator"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}

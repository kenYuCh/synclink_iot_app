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

enum StatusType implements _i1.SerializableModel {
  active,
  inactive,
  pending,
  error,
  warning,
  info,
  success,
  failed,
  cancelled,
  expired,
  suspended,
  deleted;

  static StatusType fromJson(String name) {
    switch (name) {
      case 'active':
        return StatusType.active;
      case 'inactive':
        return StatusType.inactive;
      case 'pending':
        return StatusType.pending;
      case 'error':
        return StatusType.error;
      case 'warning':
        return StatusType.warning;
      case 'info':
        return StatusType.info;
      case 'success':
        return StatusType.success;
      case 'failed':
        return StatusType.failed;
      case 'cancelled':
        return StatusType.cancelled;
      case 'expired':
        return StatusType.expired;
      case 'suspended':
        return StatusType.suspended;
      case 'deleted':
        return StatusType.deleted;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "StatusType"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}

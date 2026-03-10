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
import '../../../models/rule/schedules/weekend_model.dart' as _i2;

abstract class WeekendOperatorOption
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  WeekendOperatorOption._({
    required this.op,
    required this.label,
  });

  factory WeekendOperatorOption({
    required _i2.Weekend op,
    required String label,
  }) = _WeekendOperatorOptionImpl;

  factory WeekendOperatorOption.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return WeekendOperatorOption(
      op: _i2.Weekend.fromJson((jsonSerialization['op'] as String)),
      label: jsonSerialization['label'] as String,
    );
  }

  _i2.Weekend op;

  String label;

  /// Returns a shallow copy of this [WeekendOperatorOption]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  WeekendOperatorOption copyWith({
    _i2.Weekend? op,
    String? label,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WeekendOperatorOption',
      'op': op.toJson(),
      'label': label,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WeekendOperatorOption',
      'op': op.toJson(),
      'label': label,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _WeekendOperatorOptionImpl extends WeekendOperatorOption {
  _WeekendOperatorOptionImpl({
    required _i2.Weekend op,
    required String label,
  }) : super._(
         op: op,
         label: label,
       );

  /// Returns a shallow copy of this [WeekendOperatorOption]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  WeekendOperatorOption copyWith({
    _i2.Weekend? op,
    String? label,
  }) {
    return WeekendOperatorOption(
      op: op ?? this.op,
      label: label ?? this.label,
    );
  }
}

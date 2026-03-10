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
import '../../../models/rule/rule_model.dart' as _i2;
import '../../../models/rule/sensor_trigger/sensor_trigger_option.dart' as _i3;
import 'package:synclinkiotapp_client/src/protocol/protocol.dart' as _i4;

abstract class RuleManualTaskModel implements _i1.SerializableModel {
  RuleManualTaskModel._({
    this.id,
    this.rule,
    this.relayOptions,
    this.duration,
    this.ramps,
  });

  factory RuleManualTaskModel({
    int? id,
    _i2.AutomationRule? rule,
    List<_i3.SensorTriggerOption>? relayOptions,
    int? duration,
    int? ramps,
  }) = _RuleManualTaskModelImpl;

  factory RuleManualTaskModel.fromJson(Map<String, dynamic> jsonSerialization) {
    return RuleManualTaskModel(
      id: jsonSerialization['id'] as int?,
      rule: jsonSerialization['rule'] == null
          ? null
          : _i4.Protocol().deserialize<_i2.AutomationRule>(
              jsonSerialization['rule'],
            ),
      relayOptions: jsonSerialization['relayOptions'] == null
          ? null
          : _i4.Protocol().deserialize<List<_i3.SensorTriggerOption>>(
              jsonSerialization['relayOptions'],
            ),
      duration: jsonSerialization['duration'] as int?,
      ramps: jsonSerialization['ramps'] as int?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _i2.AutomationRule? rule;

  List<_i3.SensorTriggerOption>? relayOptions;

  int? duration;

  int? ramps;

  /// Returns a shallow copy of this [RuleManualTaskModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  RuleManualTaskModel copyWith({
    int? id,
    _i2.AutomationRule? rule,
    List<_i3.SensorTriggerOption>? relayOptions,
    int? duration,
    int? ramps,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RuleManualTaskModel',
      if (id != null) 'id': id,
      if (rule != null) 'rule': rule?.toJson(),
      if (relayOptions != null)
        'relayOptions': relayOptions?.toJson(valueToJson: (v) => v.toJson()),
      if (duration != null) 'duration': duration,
      if (ramps != null) 'ramps': ramps,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RuleManualTaskModelImpl extends RuleManualTaskModel {
  _RuleManualTaskModelImpl({
    int? id,
    _i2.AutomationRule? rule,
    List<_i3.SensorTriggerOption>? relayOptions,
    int? duration,
    int? ramps,
  }) : super._(
         id: id,
         rule: rule,
         relayOptions: relayOptions,
         duration: duration,
         ramps: ramps,
       );

  /// Returns a shallow copy of this [RuleManualTaskModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  RuleManualTaskModel copyWith({
    Object? id = _Undefined,
    Object? rule = _Undefined,
    Object? relayOptions = _Undefined,
    Object? duration = _Undefined,
    Object? ramps = _Undefined,
  }) {
    return RuleManualTaskModel(
      id: id is int? ? id : this.id,
      rule: rule is _i2.AutomationRule? ? rule : this.rule?.copyWith(),
      relayOptions: relayOptions is List<_i3.SensorTriggerOption>?
          ? relayOptions
          : this.relayOptions?.map((e0) => e0.copyWith()).toList(),
      duration: duration is int? ? duration : this.duration,
      ramps: ramps is int? ? ramps : this.ramps,
    );
  }
}

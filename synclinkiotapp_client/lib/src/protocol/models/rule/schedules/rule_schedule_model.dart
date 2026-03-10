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
import '../../../models/rule/schedules/schedule_timer.dart' as _i4;
import 'package:synclinkiotapp_client/src/protocol/protocol.dart' as _i5;

abstract class RuleScheduleModel implements _i1.SerializableModel {
  RuleScheduleModel._({
    this.id,
    this.rule,
    this.relayOptions,
    required this.weekendOptions,
  });

  factory RuleScheduleModel({
    int? id,
    _i2.AutomationRule? rule,
    List<_i3.SensorTriggerOption>? relayOptions,
    required List<_i4.ScheduleTimer> weekendOptions,
  }) = _RuleScheduleModelImpl;

  factory RuleScheduleModel.fromJson(Map<String, dynamic> jsonSerialization) {
    return RuleScheduleModel(
      id: jsonSerialization['id'] as int?,
      rule: jsonSerialization['rule'] == null
          ? null
          : _i5.Protocol().deserialize<_i2.AutomationRule>(
              jsonSerialization['rule'],
            ),
      relayOptions: jsonSerialization['relayOptions'] == null
          ? null
          : _i5.Protocol().deserialize<List<_i3.SensorTriggerOption>>(
              jsonSerialization['relayOptions'],
            ),
      weekendOptions: _i5.Protocol().deserialize<List<_i4.ScheduleTimer>>(
        jsonSerialization['weekendOptions'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _i2.AutomationRule? rule;

  List<_i3.SensorTriggerOption>? relayOptions;

  List<_i4.ScheduleTimer> weekendOptions;

  /// Returns a shallow copy of this [RuleScheduleModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  RuleScheduleModel copyWith({
    int? id,
    _i2.AutomationRule? rule,
    List<_i3.SensorTriggerOption>? relayOptions,
    List<_i4.ScheduleTimer>? weekendOptions,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RuleScheduleModel',
      if (id != null) 'id': id,
      if (rule != null) 'rule': rule?.toJson(),
      if (relayOptions != null)
        'relayOptions': relayOptions?.toJson(valueToJson: (v) => v.toJson()),
      'weekendOptions': weekendOptions.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RuleScheduleModelImpl extends RuleScheduleModel {
  _RuleScheduleModelImpl({
    int? id,
    _i2.AutomationRule? rule,
    List<_i3.SensorTriggerOption>? relayOptions,
    required List<_i4.ScheduleTimer> weekendOptions,
  }) : super._(
         id: id,
         rule: rule,
         relayOptions: relayOptions,
         weekendOptions: weekendOptions,
       );

  /// Returns a shallow copy of this [RuleScheduleModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  RuleScheduleModel copyWith({
    Object? id = _Undefined,
    Object? rule = _Undefined,
    Object? relayOptions = _Undefined,
    List<_i4.ScheduleTimer>? weekendOptions,
  }) {
    return RuleScheduleModel(
      id: id is int? ? id : this.id,
      rule: rule is _i2.AutomationRule? ? rule : this.rule?.copyWith(),
      relayOptions: relayOptions is List<_i3.SensorTriggerOption>?
          ? relayOptions
          : this.relayOptions?.map((e0) => e0.copyWith()).toList(),
      weekendOptions:
          weekendOptions ??
          this.weekendOptions.map((e0) => e0.copyWith()).toList(),
    );
  }
}

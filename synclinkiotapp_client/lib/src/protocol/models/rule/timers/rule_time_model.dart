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

abstract class RuleTimerModel implements _i1.SerializableModel {
  RuleTimerModel._({
    this.id,
    this.rule,
    this.relayOptions,
    this.startTime,
    this.stopTime,
    this.duration,
    this.interval,
    this.frequency,
  });

  factory RuleTimerModel({
    int? id,
    _i2.AutomationRule? rule,
    List<_i3.SensorTriggerOption>? relayOptions,
    String? startTime,
    String? stopTime,
    int? duration,
    int? interval,
    int? frequency,
  }) = _RuleTimerModelImpl;

  factory RuleTimerModel.fromJson(Map<String, dynamic> jsonSerialization) {
    return RuleTimerModel(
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
      startTime: jsonSerialization['startTime'] as String?,
      stopTime: jsonSerialization['stopTime'] as String?,
      duration: jsonSerialization['duration'] as int?,
      interval: jsonSerialization['interval'] as int?,
      frequency: jsonSerialization['frequency'] as int?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _i2.AutomationRule? rule;

  List<_i3.SensorTriggerOption>? relayOptions;

  String? startTime;

  String? stopTime;

  int? duration;

  int? interval;

  int? frequency;

  /// Returns a shallow copy of this [RuleTimerModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  RuleTimerModel copyWith({
    int? id,
    _i2.AutomationRule? rule,
    List<_i3.SensorTriggerOption>? relayOptions,
    String? startTime,
    String? stopTime,
    int? duration,
    int? interval,
    int? frequency,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RuleTimerModel',
      if (id != null) 'id': id,
      if (rule != null) 'rule': rule?.toJson(),
      if (relayOptions != null)
        'relayOptions': relayOptions?.toJson(valueToJson: (v) => v.toJson()),
      if (startTime != null) 'startTime': startTime,
      if (stopTime != null) 'stopTime': stopTime,
      if (duration != null) 'duration': duration,
      if (interval != null) 'interval': interval,
      if (frequency != null) 'frequency': frequency,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RuleTimerModelImpl extends RuleTimerModel {
  _RuleTimerModelImpl({
    int? id,
    _i2.AutomationRule? rule,
    List<_i3.SensorTriggerOption>? relayOptions,
    String? startTime,
    String? stopTime,
    int? duration,
    int? interval,
    int? frequency,
  }) : super._(
         id: id,
         rule: rule,
         relayOptions: relayOptions,
         startTime: startTime,
         stopTime: stopTime,
         duration: duration,
         interval: interval,
         frequency: frequency,
       );

  /// Returns a shallow copy of this [RuleTimerModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  RuleTimerModel copyWith({
    Object? id = _Undefined,
    Object? rule = _Undefined,
    Object? relayOptions = _Undefined,
    Object? startTime = _Undefined,
    Object? stopTime = _Undefined,
    Object? duration = _Undefined,
    Object? interval = _Undefined,
    Object? frequency = _Undefined,
  }) {
    return RuleTimerModel(
      id: id is int? ? id : this.id,
      rule: rule is _i2.AutomationRule? ? rule : this.rule?.copyWith(),
      relayOptions: relayOptions is List<_i3.SensorTriggerOption>?
          ? relayOptions
          : this.relayOptions?.map((e0) => e0.copyWith()).toList(),
      startTime: startTime is String? ? startTime : this.startTime,
      stopTime: stopTime is String? ? stopTime : this.stopTime,
      duration: duration is int? ? duration : this.duration,
      interval: interval is int? ? interval : this.interval,
      frequency: frequency is int? ? frequency : this.frequency,
    );
  }
}

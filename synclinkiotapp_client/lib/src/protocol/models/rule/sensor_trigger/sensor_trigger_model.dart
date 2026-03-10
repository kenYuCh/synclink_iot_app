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
import '../../../models/rule/sensor_trigger/threshold_operator.dart' as _i4;
import 'package:synclinkiotapp_client/src/protocol/protocol.dart' as _i5;

abstract class RuleSensorTriggerModel implements _i1.SerializableModel {
  RuleSensorTriggerModel._({
    this.id,
    this.rule,
    required this.sensorOptions,
    required this.aboveOp,
    this.aboveThreshold,
    this.aboveThresholdMin,
    this.aboveThresholdMax,
    this.aboveRelayOptions,
    required this.underOp,
    this.underThreshold,
    this.underThresholdMin,
    this.underThresholdMax,
    this.underRelayOptions,
  });

  factory RuleSensorTriggerModel({
    int? id,
    _i2.AutomationRule? rule,
    required _i3.SensorTriggerOption sensorOptions,
    required _i4.ThresholdOperatorOption aboveOp,
    double? aboveThreshold,
    double? aboveThresholdMin,
    double? aboveThresholdMax,
    List<_i3.SensorTriggerOption>? aboveRelayOptions,
    required _i4.ThresholdOperatorOption underOp,
    double? underThreshold,
    double? underThresholdMin,
    double? underThresholdMax,
    List<_i3.SensorTriggerOption>? underRelayOptions,
  }) = _RuleSensorTriggerModelImpl;

  factory RuleSensorTriggerModel.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return RuleSensorTriggerModel(
      id: jsonSerialization['id'] as int?,
      rule: jsonSerialization['rule'] == null
          ? null
          : _i5.Protocol().deserialize<_i2.AutomationRule>(
              jsonSerialization['rule'],
            ),
      sensorOptions: _i5.Protocol().deserialize<_i3.SensorTriggerOption>(
        jsonSerialization['sensorOptions'],
      ),
      aboveOp: _i5.Protocol().deserialize<_i4.ThresholdOperatorOption>(
        jsonSerialization['aboveOp'],
      ),
      aboveThreshold: (jsonSerialization['aboveThreshold'] as num?)?.toDouble(),
      aboveThresholdMin: (jsonSerialization['aboveThresholdMin'] as num?)
          ?.toDouble(),
      aboveThresholdMax: (jsonSerialization['aboveThresholdMax'] as num?)
          ?.toDouble(),
      aboveRelayOptions: jsonSerialization['aboveRelayOptions'] == null
          ? null
          : _i5.Protocol().deserialize<List<_i3.SensorTriggerOption>>(
              jsonSerialization['aboveRelayOptions'],
            ),
      underOp: _i5.Protocol().deserialize<_i4.ThresholdOperatorOption>(
        jsonSerialization['underOp'],
      ),
      underThreshold: (jsonSerialization['underThreshold'] as num?)?.toDouble(),
      underThresholdMin: (jsonSerialization['underThresholdMin'] as num?)
          ?.toDouble(),
      underThresholdMax: (jsonSerialization['underThresholdMax'] as num?)
          ?.toDouble(),
      underRelayOptions: jsonSerialization['underRelayOptions'] == null
          ? null
          : _i5.Protocol().deserialize<List<_i3.SensorTriggerOption>>(
              jsonSerialization['underRelayOptions'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _i2.AutomationRule? rule;

  _i3.SensorTriggerOption sensorOptions;

  _i4.ThresholdOperatorOption aboveOp;

  double? aboveThreshold;

  double? aboveThresholdMin;

  double? aboveThresholdMax;

  List<_i3.SensorTriggerOption>? aboveRelayOptions;

  _i4.ThresholdOperatorOption underOp;

  double? underThreshold;

  double? underThresholdMin;

  double? underThresholdMax;

  List<_i3.SensorTriggerOption>? underRelayOptions;

  /// Returns a shallow copy of this [RuleSensorTriggerModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  RuleSensorTriggerModel copyWith({
    int? id,
    _i2.AutomationRule? rule,
    _i3.SensorTriggerOption? sensorOptions,
    _i4.ThresholdOperatorOption? aboveOp,
    double? aboveThreshold,
    double? aboveThresholdMin,
    double? aboveThresholdMax,
    List<_i3.SensorTriggerOption>? aboveRelayOptions,
    _i4.ThresholdOperatorOption? underOp,
    double? underThreshold,
    double? underThresholdMin,
    double? underThresholdMax,
    List<_i3.SensorTriggerOption>? underRelayOptions,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RuleSensorTriggerModel',
      if (id != null) 'id': id,
      if (rule != null) 'rule': rule?.toJson(),
      'sensorOptions': sensorOptions.toJson(),
      'aboveOp': aboveOp.toJson(),
      if (aboveThreshold != null) 'aboveThreshold': aboveThreshold,
      if (aboveThresholdMin != null) 'aboveThresholdMin': aboveThresholdMin,
      if (aboveThresholdMax != null) 'aboveThresholdMax': aboveThresholdMax,
      if (aboveRelayOptions != null)
        'aboveRelayOptions': aboveRelayOptions?.toJson(
          valueToJson: (v) => v.toJson(),
        ),
      'underOp': underOp.toJson(),
      if (underThreshold != null) 'underThreshold': underThreshold,
      if (underThresholdMin != null) 'underThresholdMin': underThresholdMin,
      if (underThresholdMax != null) 'underThresholdMax': underThresholdMax,
      if (underRelayOptions != null)
        'underRelayOptions': underRelayOptions?.toJson(
          valueToJson: (v) => v.toJson(),
        ),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RuleSensorTriggerModelImpl extends RuleSensorTriggerModel {
  _RuleSensorTriggerModelImpl({
    int? id,
    _i2.AutomationRule? rule,
    required _i3.SensorTriggerOption sensorOptions,
    required _i4.ThresholdOperatorOption aboveOp,
    double? aboveThreshold,
    double? aboveThresholdMin,
    double? aboveThresholdMax,
    List<_i3.SensorTriggerOption>? aboveRelayOptions,
    required _i4.ThresholdOperatorOption underOp,
    double? underThreshold,
    double? underThresholdMin,
    double? underThresholdMax,
    List<_i3.SensorTriggerOption>? underRelayOptions,
  }) : super._(
         id: id,
         rule: rule,
         sensorOptions: sensorOptions,
         aboveOp: aboveOp,
         aboveThreshold: aboveThreshold,
         aboveThresholdMin: aboveThresholdMin,
         aboveThresholdMax: aboveThresholdMax,
         aboveRelayOptions: aboveRelayOptions,
         underOp: underOp,
         underThreshold: underThreshold,
         underThresholdMin: underThresholdMin,
         underThresholdMax: underThresholdMax,
         underRelayOptions: underRelayOptions,
       );

  /// Returns a shallow copy of this [RuleSensorTriggerModel]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  RuleSensorTriggerModel copyWith({
    Object? id = _Undefined,
    Object? rule = _Undefined,
    _i3.SensorTriggerOption? sensorOptions,
    _i4.ThresholdOperatorOption? aboveOp,
    Object? aboveThreshold = _Undefined,
    Object? aboveThresholdMin = _Undefined,
    Object? aboveThresholdMax = _Undefined,
    Object? aboveRelayOptions = _Undefined,
    _i4.ThresholdOperatorOption? underOp,
    Object? underThreshold = _Undefined,
    Object? underThresholdMin = _Undefined,
    Object? underThresholdMax = _Undefined,
    Object? underRelayOptions = _Undefined,
  }) {
    return RuleSensorTriggerModel(
      id: id is int? ? id : this.id,
      rule: rule is _i2.AutomationRule? ? rule : this.rule?.copyWith(),
      sensorOptions: sensorOptions ?? this.sensorOptions.copyWith(),
      aboveOp: aboveOp ?? this.aboveOp.copyWith(),
      aboveThreshold: aboveThreshold is double?
          ? aboveThreshold
          : this.aboveThreshold,
      aboveThresholdMin: aboveThresholdMin is double?
          ? aboveThresholdMin
          : this.aboveThresholdMin,
      aboveThresholdMax: aboveThresholdMax is double?
          ? aboveThresholdMax
          : this.aboveThresholdMax,
      aboveRelayOptions: aboveRelayOptions is List<_i3.SensorTriggerOption>?
          ? aboveRelayOptions
          : this.aboveRelayOptions?.map((e0) => e0.copyWith()).toList(),
      underOp: underOp ?? this.underOp.copyWith(),
      underThreshold: underThreshold is double?
          ? underThreshold
          : this.underThreshold,
      underThresholdMin: underThresholdMin is double?
          ? underThresholdMin
          : this.underThresholdMin,
      underThresholdMax: underThresholdMax is double?
          ? underThresholdMax
          : this.underThresholdMax,
      underRelayOptions: underRelayOptions is List<_i3.SensorTriggerOption>?
          ? underRelayOptions
          : this.underRelayOptions?.map((e0) => e0.copyWith()).toList(),
    );
  }
}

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
import '../../models/rule/rule_type.dart' as _i2;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i3;
import '../../models/rule/sensor_trigger/sensor_trigger_model.dart' as _i4;
import '../../models/rule/tasks/rule_task_model.dart' as _i5;
import '../../models/rule/timers/rule_time_model.dart' as _i6;
import '../../models/rule/schedules/rule_schedule_model.dart' as _i7;
import 'package:synclinkiotapp_client/src/protocol/protocol.dart' as _i8;

abstract class AutomationRule implements _i1.SerializableModel {
  AutomationRule._({
    this.id,
    required this.displayName,
    required this.enabled,
    required this.tag,
    required this.authUserId,
    this.authUser,
    this.sensorTriggerId,
    this.sensorTrigger,
    this.manualTaskId,
    this.manualTask,
    this.timerId,
    this.timer,
    this.scheduleId,
    this.schedule,
  });

  factory AutomationRule({
    int? id,
    required String displayName,
    required bool enabled,
    required _i2.RuleType tag,
    required _i1.UuidValue authUserId,
    _i3.AuthUser? authUser,
    int? sensorTriggerId,
    _i4.RuleSensorTriggerModel? sensorTrigger,
    int? manualTaskId,
    _i5.RuleManualTaskModel? manualTask,
    int? timerId,
    _i6.RuleTimerModel? timer,
    int? scheduleId,
    _i7.RuleScheduleModel? schedule,
  }) = _AutomationRuleImpl;

  factory AutomationRule.fromJson(Map<String, dynamic> jsonSerialization) {
    return AutomationRule(
      id: jsonSerialization['id'] as int?,
      displayName: jsonSerialization['displayName'] as String,
      enabled: jsonSerialization['enabled'] as bool,
      tag: _i2.RuleType.fromJson((jsonSerialization['tag'] as String)),
      authUserId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i8.Protocol().deserialize<_i3.AuthUser>(
              jsonSerialization['authUser'],
            ),
      sensorTriggerId: jsonSerialization['sensorTriggerId'] as int?,
      sensorTrigger: jsonSerialization['sensorTrigger'] == null
          ? null
          : _i8.Protocol().deserialize<_i4.RuleSensorTriggerModel>(
              jsonSerialization['sensorTrigger'],
            ),
      manualTaskId: jsonSerialization['manualTaskId'] as int?,
      manualTask: jsonSerialization['manualTask'] == null
          ? null
          : _i8.Protocol().deserialize<_i5.RuleManualTaskModel>(
              jsonSerialization['manualTask'],
            ),
      timerId: jsonSerialization['timerId'] as int?,
      timer: jsonSerialization['timer'] == null
          ? null
          : _i8.Protocol().deserialize<_i6.RuleTimerModel>(
              jsonSerialization['timer'],
            ),
      scheduleId: jsonSerialization['scheduleId'] as int?,
      schedule: jsonSerialization['schedule'] == null
          ? null
          : _i8.Protocol().deserialize<_i7.RuleScheduleModel>(
              jsonSerialization['schedule'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String displayName;

  bool enabled;

  _i2.RuleType tag;

  _i1.UuidValue authUserId;

  _i3.AuthUser? authUser;

  int? sensorTriggerId;

  _i4.RuleSensorTriggerModel? sensorTrigger;

  int? manualTaskId;

  _i5.RuleManualTaskModel? manualTask;

  int? timerId;

  _i6.RuleTimerModel? timer;

  int? scheduleId;

  _i7.RuleScheduleModel? schedule;

  /// Returns a shallow copy of this [AutomationRule]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  AutomationRule copyWith({
    int? id,
    String? displayName,
    bool? enabled,
    _i2.RuleType? tag,
    _i1.UuidValue? authUserId,
    _i3.AuthUser? authUser,
    int? sensorTriggerId,
    _i4.RuleSensorTriggerModel? sensorTrigger,
    int? manualTaskId,
    _i5.RuleManualTaskModel? manualTask,
    int? timerId,
    _i6.RuleTimerModel? timer,
    int? scheduleId,
    _i7.RuleScheduleModel? schedule,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AutomationRule',
      if (id != null) 'id': id,
      'displayName': displayName,
      'enabled': enabled,
      'tag': tag.toJson(),
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      if (sensorTriggerId != null) 'sensorTriggerId': sensorTriggerId,
      if (sensorTrigger != null) 'sensorTrigger': sensorTrigger?.toJson(),
      if (manualTaskId != null) 'manualTaskId': manualTaskId,
      if (manualTask != null) 'manualTask': manualTask?.toJson(),
      if (timerId != null) 'timerId': timerId,
      if (timer != null) 'timer': timer?.toJson(),
      if (scheduleId != null) 'scheduleId': scheduleId,
      if (schedule != null) 'schedule': schedule?.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AutomationRuleImpl extends AutomationRule {
  _AutomationRuleImpl({
    int? id,
    required String displayName,
    required bool enabled,
    required _i2.RuleType tag,
    required _i1.UuidValue authUserId,
    _i3.AuthUser? authUser,
    int? sensorTriggerId,
    _i4.RuleSensorTriggerModel? sensorTrigger,
    int? manualTaskId,
    _i5.RuleManualTaskModel? manualTask,
    int? timerId,
    _i6.RuleTimerModel? timer,
    int? scheduleId,
    _i7.RuleScheduleModel? schedule,
  }) : super._(
         id: id,
         displayName: displayName,
         enabled: enabled,
         tag: tag,
         authUserId: authUserId,
         authUser: authUser,
         sensorTriggerId: sensorTriggerId,
         sensorTrigger: sensorTrigger,
         manualTaskId: manualTaskId,
         manualTask: manualTask,
         timerId: timerId,
         timer: timer,
         scheduleId: scheduleId,
         schedule: schedule,
       );

  /// Returns a shallow copy of this [AutomationRule]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  AutomationRule copyWith({
    Object? id = _Undefined,
    String? displayName,
    bool? enabled,
    _i2.RuleType? tag,
    _i1.UuidValue? authUserId,
    Object? authUser = _Undefined,
    Object? sensorTriggerId = _Undefined,
    Object? sensorTrigger = _Undefined,
    Object? manualTaskId = _Undefined,
    Object? manualTask = _Undefined,
    Object? timerId = _Undefined,
    Object? timer = _Undefined,
    Object? scheduleId = _Undefined,
    Object? schedule = _Undefined,
  }) {
    return AutomationRule(
      id: id is int? ? id : this.id,
      displayName: displayName ?? this.displayName,
      enabled: enabled ?? this.enabled,
      tag: tag ?? this.tag,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _i3.AuthUser?
          ? authUser
          : this.authUser?.copyWith(),
      sensorTriggerId: sensorTriggerId is int?
          ? sensorTriggerId
          : this.sensorTriggerId,
      sensorTrigger: sensorTrigger is _i4.RuleSensorTriggerModel?
          ? sensorTrigger
          : this.sensorTrigger?.copyWith(),
      manualTaskId: manualTaskId is int? ? manualTaskId : this.manualTaskId,
      manualTask: manualTask is _i5.RuleManualTaskModel?
          ? manualTask
          : this.manualTask?.copyWith(),
      timerId: timerId is int? ? timerId : this.timerId,
      timer: timer is _i6.RuleTimerModel? ? timer : this.timer?.copyWith(),
      scheduleId: scheduleId is int? ? scheduleId : this.scheduleId,
      schedule: schedule is _i7.RuleScheduleModel?
          ? schedule
          : this.schedule?.copyWith(),
    );
  }
}

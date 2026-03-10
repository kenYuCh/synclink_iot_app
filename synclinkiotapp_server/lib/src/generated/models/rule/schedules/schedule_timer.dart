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
import '../../../models/rule/schedules/weekend_operator.dart' as _i2;
import 'package:synclinkiotapp_server/src/generated/protocol.dart' as _i3;

abstract class ScheduleTimer
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  ScheduleTimer._({
    this.weekend,
    this.startTime,
    this.stopTime,
    this.duration,
    this.interval,
    this.mode,
    this.frequency,
    required this.enabled,
  });

  factory ScheduleTimer({
    _i2.WeekendOperatorOption? weekend,
    String? startTime,
    String? stopTime,
    int? duration,
    int? interval,
    int? mode,
    int? frequency,
    required bool enabled,
  }) = _ScheduleTimerImpl;

  factory ScheduleTimer.fromJson(Map<String, dynamic> jsonSerialization) {
    return ScheduleTimer(
      weekend: jsonSerialization['weekend'] == null
          ? null
          : _i3.Protocol().deserialize<_i2.WeekendOperatorOption>(
              jsonSerialization['weekend'],
            ),
      startTime: jsonSerialization['startTime'] as String?,
      stopTime: jsonSerialization['stopTime'] as String?,
      duration: jsonSerialization['duration'] as int?,
      interval: jsonSerialization['interval'] as int?,
      mode: jsonSerialization['mode'] as int?,
      frequency: jsonSerialization['frequency'] as int?,
      enabled: jsonSerialization['enabled'] as bool,
    );
  }

  _i2.WeekendOperatorOption? weekend;

  String? startTime;

  String? stopTime;

  int? duration;

  int? interval;

  int? mode;

  int? frequency;

  bool enabled;

  /// Returns a shallow copy of this [ScheduleTimer]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ScheduleTimer copyWith({
    _i2.WeekendOperatorOption? weekend,
    String? startTime,
    String? stopTime,
    int? duration,
    int? interval,
    int? mode,
    int? frequency,
    bool? enabled,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ScheduleTimer',
      if (weekend != null) 'weekend': weekend?.toJson(),
      if (startTime != null) 'startTime': startTime,
      if (stopTime != null) 'stopTime': stopTime,
      if (duration != null) 'duration': duration,
      if (interval != null) 'interval': interval,
      if (mode != null) 'mode': mode,
      if (frequency != null) 'frequency': frequency,
      'enabled': enabled,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ScheduleTimer',
      if (weekend != null) 'weekend': weekend?.toJsonForProtocol(),
      if (startTime != null) 'startTime': startTime,
      if (stopTime != null) 'stopTime': stopTime,
      if (duration != null) 'duration': duration,
      if (interval != null) 'interval': interval,
      if (mode != null) 'mode': mode,
      if (frequency != null) 'frequency': frequency,
      'enabled': enabled,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ScheduleTimerImpl extends ScheduleTimer {
  _ScheduleTimerImpl({
    _i2.WeekendOperatorOption? weekend,
    String? startTime,
    String? stopTime,
    int? duration,
    int? interval,
    int? mode,
    int? frequency,
    required bool enabled,
  }) : super._(
         weekend: weekend,
         startTime: startTime,
         stopTime: stopTime,
         duration: duration,
         interval: interval,
         mode: mode,
         frequency: frequency,
         enabled: enabled,
       );

  /// Returns a shallow copy of this [ScheduleTimer]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ScheduleTimer copyWith({
    Object? weekend = _Undefined,
    Object? startTime = _Undefined,
    Object? stopTime = _Undefined,
    Object? duration = _Undefined,
    Object? interval = _Undefined,
    Object? mode = _Undefined,
    Object? frequency = _Undefined,
    bool? enabled,
  }) {
    return ScheduleTimer(
      weekend: weekend is _i2.WeekendOperatorOption?
          ? weekend
          : this.weekend?.copyWith(),
      startTime: startTime is String? ? startTime : this.startTime,
      stopTime: stopTime is String? ? stopTime : this.stopTime,
      duration: duration is int? ? duration : this.duration,
      interval: interval is int? ? interval : this.interval,
      mode: mode is int? ? mode : this.mode,
      frequency: frequency is int? ? frequency : this.frequency,
      enabled: enabled ?? this.enabled,
    );
  }
}

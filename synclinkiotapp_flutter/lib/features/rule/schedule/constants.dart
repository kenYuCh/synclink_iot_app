// Schedule
class RuleScheduleEditKey {
  static const displayName = "schedule-displayName";
  static const enabled = "schedule-enabled";
  static const actuatorOptions = "schedule-actuator-options";
  static const weekendOptions = "schedule-weekend-options";
  static const startTime = "schedule-start-time";
  static const stopTime = "schedule-stop-time";
  static const duration = "schedule-duration";
  static const interval = "schedule-interval";
  static const allKeys = [
    displayName,
    enabled,
    actuatorOptions,
    weekendOptions,
    startTime,
    stopTime,
    duration,
    interval,
  ];
  static String fullKey(String tempKey, String field) => "${tempKey}_$field";
}

// Schedule +  Timer (weekend + time)
class ScheduleTimerEditKey {
  // 這些字串必須跟 UI 裡面手寫的後綴一致，例如: _startTime, _duration
  static const enabled = "schedule-timer-enabled";
  static const duration = "schedule-timer-duration";
  static const startTime = "schedule-timer-start-time";
  static const stopTime = "schedule-timer-stop-time";
  static const interval = "schedule-timer-interval";
  static const weekend = "schedule-timer-weekend";
  static const mode = "schedule-timer-mode";
  static const frequency = "schedule-timer-frequency";
  static const allKeys = [
    enabled,
    duration,
    startTime,
    stopTime,
    interval,
    weekend,
    mode,
    frequency,
  ];
  static String fullKey(String tempKey, String field) => "${tempKey}_$field";
}

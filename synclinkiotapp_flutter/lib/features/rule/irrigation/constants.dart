// Schedule
class RuleIrrigationEditKey {
  static const displayName = "irrigation-displayName";
  static const enabled = "irrigation-enabled";
  static const actuatorOptions = "irrigation-actuator-options";
  static const weekendOptions = "irrigation-weekend-options";
  static const startTime = "irrigation-start-time";
  static const stopTime = "irrigation-stop-time";
  static const duration = "irrigation-duration";
  static const interval = "irrigation-interval";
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

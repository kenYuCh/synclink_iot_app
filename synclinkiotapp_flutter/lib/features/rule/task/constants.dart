class RuleTaskEditKey {
  static const displayName = "displayName";
  static const enabled = "enabled";
  static const actuatorOptions = "actuator-options";
  static const duration = "duration";
  static const ramps = "ramps";
  static const allKeys = [
    displayName,
    enabled,
    actuatorOptions,
    duration,
    ramps,
  ];
  static String fullKey(String tempKey, String field) => "${tempKey}_$field";
}
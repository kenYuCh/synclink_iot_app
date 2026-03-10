class SensorTriggerEditKey {
  static const displayName = "displayName";
  static const sensorOptions = "sensor-options";
  static const aboveRole = "above-role";
  static const underRole = "under-role";
  static const aboveRelayOptions = "above-relay-options";
  static const underRelayOptions = "under-relay-options";
  static const enabled = "enabled";
  static const aboveThreshold = "above-threshold";
  static const underThreshold = "under-threshold";
  static const aboveThresholdBetweenMin = "above-threshold-between-min";
  static const aboveThresholdBetweenMax = "above-threshold-between-max";
  static const underThresholdBetweenMin = "under-threshold-between-min";
  static const underThresholdBetweenMax = "under-threshold-between-max";
  static const allKeys = [
    displayName,
    sensorOptions,
    aboveRole,
    underRole,
    aboveRelayOptions,
    underRelayOptions,
    enabled,
    aboveThreshold,
    underThreshold,
    aboveThresholdBetweenMin,
    aboveThresholdBetweenMax,
    underThresholdBetweenMin,
    underThresholdBetweenMax,
  ];
  static String fullKey(String tempKey, String field) => "${tempKey}_$field";
}
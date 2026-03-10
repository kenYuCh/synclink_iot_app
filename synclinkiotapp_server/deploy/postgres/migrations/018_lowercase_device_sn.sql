-- Normalize device SN to lowercase across relational tables.
-- Reason: MQTT topics are case-sensitive and device firmware uses lowercase topics.

-- 1) devices
UPDATE devices SET sn = lower(sn) WHERE sn IS NOT NULL AND sn <> lower(sn);

-- 2) rules (device scope)
UPDATE rules SET device_sn = lower(device_sn) WHERE device_sn IS NOT NULL AND device_sn <> lower(device_sn);

-- 3) rule_events (for notifications)
UPDATE rule_events SET device_sn = lower(device_sn) WHERE device_sn IS NOT NULL AND device_sn <> lower(device_sn);

-- 4) device command logs
UPDATE device_command_logs SET device_sn = lower(device_sn) WHERE device_sn IS NOT NULL AND device_sn <> lower(device_sn);


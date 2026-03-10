-- Normalize device_sn to lowercase in telemetry (for existing rows / fresh init).
-- TimescaleDB init scripts run only on first init; for an existing DB run this manually.

UPDATE device_telemetry
SET device_sn = lower(device_sn)
WHERE device_sn IS NOT NULL AND device_sn <> lower(device_sn);


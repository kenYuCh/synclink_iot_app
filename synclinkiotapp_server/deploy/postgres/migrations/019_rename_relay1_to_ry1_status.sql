-- Rename legacy telemetry capability key from relay1 -> ry1_status for already-bound devices.
--
-- Purpose:
-- - Distinguish actuator "action (mode)" from "status (ry1_status)" in telemetry.
-- - Some older bound devices stored relay1 as a metric/status capability (often missing role or role=sensor).
--
-- Safety:
-- - Do NOT rename relay1 when it is an actuator/controller capability (role indicates command channel).
-- - Only renames items where name=relay1 AND role is not an actuator/controller-like role.

UPDATE devices
SET capabilities = (
  SELECT COALESCE(
    jsonb_agg(
      CASE
        WHEN lower(e->>'name') = 'relay1'
          AND COALESCE(lower(e->>'role'), '') NOT IN (
            'actuator',
            'controller',
            'actuator_pwm',
            'actuator_adjust',
            'actuator_ajust'
          )
        THEN jsonb_set(e, '{name}', to_jsonb('ry1_status'::text), true)
        ELSE e
      END
    ),
    '[]'::jsonb
  )
  FROM jsonb_array_elements(COALESCE(devices.capabilities, '[]'::jsonb)) AS e
)
WHERE capabilities IS NOT NULL
  AND EXISTS (
    SELECT 1
    FROM jsonb_array_elements(capabilities) AS e
    WHERE lower(e->>'name') = 'relay1'
      AND COALESCE(lower(e->>'role'), '') NOT IN (
        'actuator',
        'controller',
        'actuator_pwm',
        'actuator_adjust',
        'actuator_ajust'
      )
  );


-- Force rename capability key relay1 -> ry1_status for already-bound devices.
--
-- This migration is intentionally "force" and will rename ANY capability item with name=relay1,
-- regardless of role, so that legacy relay1-as-status data is fully cleaned up.
--
-- Note:
-- - Flutter/Go code should derive command channel "relay1" from status key "ry1_status" when needed.

UPDATE devices
SET capabilities = (
  SELECT COALESCE(
    jsonb_agg(
      CASE
        WHEN lower(e->>'name') = 'relay1'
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
  );


-- Migration 016: support unbind devices (user_id nullable) + new status "unbound"

-- 1) Allow devices.user_id to be NULL (unbind)
ALTER TABLE devices ALTER COLUMN user_id DROP NOT NULL;

-- 2) Adjust FK so deleting a user doesn't force-delete devices history
ALTER TABLE devices DROP CONSTRAINT IF EXISTS devices_user_id_fkey;
ALTER TABLE devices
  ADD CONSTRAINT devices_user_id_fkey
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL;

-- 3) Add status "unbound" so an SN can be re-claimed later
ALTER TABLE devices DROP CONSTRAINT IF EXISTS devices_status_check;
ALTER TABLE devices ADD CONSTRAINT devices_status_check
  CHECK (status IN ('pending', 'activating', 'bound', 'active', 'suspended', 'offline', 'unbound'));

COMMENT ON COLUMN devices.status IS '設備狀態：pending（待激活）, activating（激活中）, bound（已綁定）, active（已激活）, suspended（已停用）, offline（離線）, unbound（已解除綁定，等待重新配對）';


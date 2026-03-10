-- 系統 GM 帳號種子（synapseiotcloud@gmail.com）
-- 預設密碼：GM@ChangeMe123!（請於首次登入後修改）
INSERT INTO users (email, username, password_hash, name, role_id, email_verified)
SELECT
    'synapseiotcloud@gmail.com',
    'gm',
    '$2a$10$qyRoE1ystZg.FiXD0ZFWt.3LCWaUvDNiy.6xMME62/ndiK7Ri107q',
    'System GM',
    roles.id,
    true
FROM roles
WHERE name = 'gm'
ON CONFLICT (email) DO NOTHING;

-- AIoT 用戶與權限管理 Schema
-- 對應 Designed.md：組織 L1-L5、用戶 RBAC、設備註冊

-- 組織架構表（L1-L5：總部 > 區域 > 廠區 > 課別）
CREATE TABLE IF NOT EXISTS organizations (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    level INTEGER NOT NULL CHECK (level BETWEEN 1 AND 5), -- L1-L5
    parent_id BIGINT REFERENCES organizations(id) ON DELETE CASCADE,
    path LTREE, -- LTREE 用於快速查詢層級關係
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_org_path ON organizations USING GIST (path);
CREATE INDEX IF NOT EXISTS idx_org_parent ON organizations(parent_id);

-- 角色表（管理員、操作員、訪客）
CREATE TABLE IF NOT EXISTS roles (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE, -- admin, operator, guest
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- 用戶表
CREATE TABLE IF NOT EXISTS users (
    id BIGSERIAL PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    username VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL, -- bcrypt hash
    name VARCHAR(255),
    org_id BIGINT REFERENCES organizations(id) ON DELETE SET NULL,
    role_id INTEGER REFERENCES roles(id) ON DELETE SET NULL,
    email_verified BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP WITH TIME ZONE -- 軟刪除
);

CREATE INDEX IF NOT EXISTS idx_users_email ON users(email);
CREATE INDEX IF NOT EXISTS idx_users_username ON users(username);
CREATE INDEX IF NOT EXISTS idx_users_org ON users(org_id);
CREATE INDEX IF NOT EXISTS idx_users_role ON users(role_id);

-- 預設角色資料
INSERT INTO roles (name, description) VALUES
    ('admin', '系統管理員：完整權限'),
    ('operator', '操作員：設備操作權限'),
    ('guest', '訪客：僅查看權限'),
    ('gm', '系統 GM：可管理訂閱方案與全部功能權限')
ON CONFLICT (name) DO NOTHING;

-- 預設組織（L1 總部）
INSERT INTO organizations (name, level, parent_id, path) VALUES
    ('總部', 1, NULL, '1')
ON CONFLICT DO NOTHING;

# 設定檔說明

## 敏感設定（不可上傳至 Git）

以下檔案含密鑰或密碼，已加入 `.gitignore`，請自行建立：

| 檔案 | 用途 |
|------|------|
| `synclinkiotapp_server/config/google_client_secret.json` | Google OAuth 登入（Client ID / Secret） |
| `synclinkiotapp_server/config/passwords.yaml` | 資料庫、Redis、MQTT 密碼 |
| `synclinkiotapp_server/config/firebase_service_account_key.json` | Firebase 服務帳號（若使用） |
| `synclinkiotapp_server/.env` | 後端環境變數（Docker、MQTT 等） |
| `synclinkiotapp_flutter/.env` | 前端環境變數（選填） |

---

## .env 環境變數設定

`.env` 含敏感參數，**不會**隨 Git 上傳。請複製 `.env.example` 為 `.env` 並填入實際值。

### 後端（synclinkiotapp_server）

```bash
cd synclinkiotapp_server
cp .env.example .env
# 編輯 .env，填入密碼與路徑
```

#### 必要參數（Docker Compose 使用）

| 參數 | 說明 | 範例 |
|------|------|------|
| `SRVPOD_POSTGRES_USER` | Postgres 使用者 | `postgres` |
| `SRVPOD_POSTGRES_DB` | Postgres 資料庫名 | `synclinkiotapp` |
| `SRVPOD_POSTGRES_PASSWORD` | Postgres 密碼 | 強密碼 |
| `SRVPOD_REDIS_PASSWORD` | Redis 密碼 | 強密碼 |
| `SRVPOD_TSDB_USER` | TimescaleDB 使用者 | `admin_user` |
| `SRVPOD_TSDB_PASSWORD` | TimescaleDB 密碼 | 強密碼 |
| `SRVPOD_TSDB_DB` | TimescaleDB 資料庫名 | `synclinkiotapp` |

#### 選填參數

| 參數 | 說明 | 預設 |
|------|------|------|
| `TSDB_PORT` | TimescaleDB 對外 port | `5433` |
| `MQTT_GM_USER` | MQTT Broker 管理帳號 | `gm` |
| `MQTT_GM_PASSWORD` | MQTT Broker 管理密碼 | 需設定 |

#### Server 執行時（設備配對、MQTT 連線）

| 參數 | 說明 | 必填 |
|------|------|------|
| `MQTT_DEPLOY_DIR` | `deploy/mqtt` 絕對路徑，設備配對時寫入 passwd | 是（若需自動同步） |
| `MQTT_BROKER_HOST` | MQTT Broker 位址 | `localhost` |
| `MQTT_BROKER_PORT` | MQTT Broker port（帳密） | `8884` |
| `MQTT_INSECURE_SKIP_VERIFY` | 自簽憑證略過驗證 | `true` |

### 前端（synclinkiotapp_flutter）

```bash
cd synclinkiotapp_flutter
cp .env.example .env
# 通常不需修改，getServerUrl() 會依 build 模式自動選擇
```

`SERVERPOD_SERVER` 可覆寫 API 連線位址（開發預設 `http://localhost:8080`）。

---

## google_client_secret.json（Google 登入）

完整安裝步驟請見 [README.md - Google 登入設定](README.md#4-google-登入設定google_client_secretjson)。

### 快速步驟

1. 至 [Google Cloud Console](https://console.cloud.google.com/) 建立 **Web 應用程式** OAuth 2.0 憑證
2. 已授權的重新導向 URI：`http://localhost:8082`
3. 下載 JSON 後另存為 `synclinkiotapp_server/config/google_client_secret.json`

### 格式範例

```json
{
  "web": {
    "client_id": "xxx.apps.googleusercontent.com",
    "client_secret": "xxx",
    "redirect_uris": ["http://localhost:8082"]
  }
}
```

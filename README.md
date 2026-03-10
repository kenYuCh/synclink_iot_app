## Synclink IoT App 簡介

Synclink IoT App 是一套基於 **Serverpod 3.2.3 + Flutter** 的物聯網平台，提供設備註冊、即時遙測、歷史資料查詢與自動化規則等完整能力，適合智慧家庭、環境監控與小型工控情境。

- **後端**：`synclinkiotapp_server`（Serverpod，Postgres + TimescaleDB + Redis + MQTT）
- **前端**：`synclinkiotapp_flutter`（Flutter，Riverpod）
- **共用協定 / Model**：`synclinkiotapp_client`、`synclinkiotapp_shared`

---

## 主要功能

- **設備管理**
  - 以序號（SN）配對與啟用設備
  - 設備與群組 / 區域 / 產品的關聯管理
  - 設備功能點（如 `temp`、`humi`、`relay1`）的型別與顯示設定

- **遙測資料（Telemetry）**
  - 透過 MQTT 或 Hub HTTP 批次上傳感測數據
  - 即時值寫入 `ActiveServicePoint.lastValue`，供 Dashboard 快速顯示
  - 歷史 raw data 寫入 `device_telemetry`（TimescaleDB），支援時間範圍查詢（例如三天內溫度曲線）

- **自動化規則（Rule Engine）**
  - 感測觸發（Sensor Trigger）：大於 / 小於 / 介於等條件
  - 排程（Schedule）：指定時間、週期、工作日 / 週末等
  - 任務（Task）：控制設備、發送通知等
  - 排程透過 Serverpod `future_calls` 週期執行

- **儀表板與趨勢圖**
  - 儀表板顯示每個設備的即時感測值
  - 詳細頁顯示 24H 趨勢折線圖、K 線圖（OHLC），使用歷史遙測資料
  - 支援依群組 / 區域 / 選項篩選設備清單

- **使用者與權限**
  - 基於 `serverpod_auth_idp` 的帳號系統（Email / Google）
  - 群組 / 成員 / 權限（owner / admin / member / guest）
  - Endpoint 透過 `AuthenticatedEndpoint` 與 scope 控制權限

- **訂閱**
  - 無串接金流，僅假數據測試

---

## 專案結構（重點目錄）

- `synclinkiotapp_server/`
  - `lib/models/`：`*.spy.yaml` 資料模型（例如 `device_telemetry.spy.yaml`）
  - `lib/src/device/`：設備註冊、設備 CRUD、功能點管理
  - `lib/src/iot/`：遙測上傳入口（Hub / API）、`telemetry_update_stream`
  - `lib/src/mqtts/`：MQTT 連線與遙測橋接（`mqtts_telemetry_bridge.dart`）
  - `lib/src/rule/`：自動化規則 Endpoint 與 Future Call
  - `lib/src/helper/`：TimescaleDB 等共用工具
  - `docker-compose.yaml`：Postgres、TimescaleDB、Redis、MQTT broker

- `synclinkiotapp_flutter/`
  - `lib/features/dashboard/`：儀表板與感測詳細頁
  - `lib/features/device/`：設備列表與註冊流程
  - `lib/features/rule/`：排程、觸發條件與規則編輯
  - `lib/common/providers/`：Riverpod 狀態（Router、Layout、Devices 等）
  - `lib/common/nav/`：Router 導航

---

## 開發環境與前置作業

### 1. 安裝需求

- Dart / Flutter（專案目前使用 Flutter SDK 版本請依本地設定）
- Docker & Docker Compose
- PostgreSQL / TimescaleDB / Redis / MQTT 由 `docker-compose.yaml` 啟動

### 2. 啟動基礎服務（DB / Redis / MQTT / TimescaleDB）

**前置**：建立 `.env` 並填入必要參數（詳見 [CONFIG_SETUP.md - .env 設定](CONFIG_SETUP.md#env-環境變數設定)）：

```bash
cd synclinkiotapp_server
cp .env.example .env
# 編輯 .env，至少設定：SRVPOD_POSTGRES_PASSWORD、SRVPOD_REDIS_PASSWORD、SRVPOD_TSDB_PASSWORD、MQTT_GM_PASSWORD
```

在專案根目錄（synclinkiotapp）下執行：

```bash
cd synclinkiotapp_server
docker compose up -d
```

這會啟動：

- `postgres`：主業務資料庫
- `postgres_test`：測試用 DB
- `timescaledb`：時序遙測資料庫
- `redis` / `redis_test`
- `mqtt`：Mosquitto broker

### 3. 產生 Serverpod 代碼與資料表

每次修改 `*.spy.yaml` 後，都需重新產生代碼與 migration：

```bash
cd synclinkiotapp_server

# 1) 產生 Serverpod 代碼
serverpod generate

# 2) 建立 migration（更新 Postgres schema）
serverpod create-migration

# 3) 套用 migration
dart bin/main.dart --apply-migrations
```

### 4. Google 登入設定（google_client_secret.json）

本專案支援 **Google 登入**，但 `google_client_secret.json` 含敏感憑證，**不會**隨 Git 上傳。需自行建立：

#### 步驟 1：建立 Google Cloud 專案與 OAuth 憑證

1. 前往 [Google Cloud Console](https://console.cloud.google.com/)
2. 建立或選擇專案
3. 啟用 **Google People API**：  
   [APIs & Services → Library](https://console.cloud.google.com/apis/library) → 搜尋「Google People API」→ Enable
4. 設定 **OAuth 同意畫面**：  
   [APIs & Services → OAuth consent screen](https://console.cloud.google.com/apis/credentials/consent)  
   - 新增 Scopes：`.../auth/userinfo.email`、`.../auth/userinfo.profile`  
   - 開發階段可加入測試使用者
5. 建立 **OAuth 2.0 用戶端 ID**：  
   [APIs & Services → Credentials](https://console.cloud.google.com/apis/credentials) → Create Credentials → OAuth client ID  
   - 應用程式類型：**Web 應用程式**
   - **已授權的 JavaScript 來源**：`http://localhost:8082`（開發用）
   - **已授權的重新導向 URI**：`http://localhost:8082`
6. 建立後下載 JSON 檔

#### 步驟 2：放置憑證檔

將下載的 JSON 檔複製到後端 config 目錄，並命名為 `google_client_secret.json`：

```bash
# 從專案根目錄（synclinkiotapp）執行
cp /path/to/下載的憑證.json synclinkiotapp_server/config/google_client_secret.json
```

或手動建立 `synclinkiotapp_server/config/google_client_secret.json`，格式如下：

```json
{
  "web": {
    "client_id": "你的_CLIENT_ID.apps.googleusercontent.com",
    "client_secret": "你的_CLIENT_SECRET",
    "redirect_uris": ["http://localhost:8082"]
  }
}
```

#### 步驟 3：確認檔案存在

```bash
ls synclinkiotapp_server/config/google_client_secret.json
```

若檔案不存在，後端啟動時 Google 登入會失敗。此檔案已加入 `.gitignore`，**請勿**提交至 Git。

> 其他敏感設定檔（`passwords.yaml`、`.env` 等）請參考 [CONFIG_SETUP.md](CONFIG_SETUP.md)。

---

## 啟動後端（Serverpod）

在 `synclinkiotapp_server` 目錄：

```bash
cd synclinkiotapp_server
# 若需設備配對時自動同步 MQTT passwd，請設 MQTT_DEPLOY_DIR
MQTT_DEPLOY_DIR="$(pwd)/deploy/mqtt" dart bin/main.dart
# 或使用 run_server.sh（已含 MQTT 環境變數）
./run_server.sh
```

預設會啟動：

- gRPC / HTTP API
- Serverpod web panel（依設定 port）
- MQTT / Future Calls / Stream 等服務

---

## 啟動前端（Flutter App）

在 `synclinkiotapp_flutter` 目錄：

```bash
cd synclinkiotapp_flutter
flutter pub get
flutter run
```

App 啟動後會透過 `synclinkiotapp_client` 連線到 Serverpod 後端，並透過 Riverpod Notifier 取得設備 / 遙測 / 規則等資料。

---

## 基本使用流程

### 1. 使用者註冊與登入

1. **Google 登入**：需先完成 [Google 登入設定](#4-google-登入設定google_client_secretjson)，將 `google_client_secret.json` 放置於 `synclinkiotapp_server/config/`。
2. 啟動後端與前端 App。
3. 在 App 上透過 Email / Google 等方式註冊登入（依實際啟用的 IdP）。
4. 建立 Group / Area 作為設備容器（可選）。

### 2. 設備配對與啟用

1. 在 App 的設備頁面輸入設備序號（SN）、選擇產品型號。
2. 後端透過 `deviceProvision` Endpoint 驗證與綁定使用者。
3. 成功後，設備會出現在 Dashboard 並可開始接收遙測資料。

### 3. 上傳遙測資料

有兩種典型方式：

- **MQTT 遙測**：設備發佈至 `devices/{sn}/telemetry`，後端 `mqtts_telemetry_bridge` 解析並寫入：
  - 最新值：`ActiveServicePoint.lastValue`（Postgres）
  - 歷史：`device_telemetry`（TimescaleDB）
- **Hub 批次上傳**：Gateway 以 HTTP 呼叫 `data.uploadHubData`，一次上傳多個子設備點位。

### 4. 查看即時與歷史數據

- Dashboard 顯示每台設備主要感測值。
- 點擊某個感測項目進入詳細頁：
  - 1小時前、24小時、3天、7天、1個月、3個月、6個月、一年折線圖（使用 `getTelemetryRange` 從歷史表撈取）以及自選時段

### 5. 建立自動化規則

1. 進入規則頁面，選擇觸發來源（某設備的感測點）。
2. 設定條件（例如：溫度 > 30℃）。
3. 選擇執行動作（例如：打開風扇繼電器）。
4. 可選擇排程（僅在工作日、特定時段生效）。
5. 規則會由 Serverpod 的 `future_calls` 週期執行與評估。

---

## 進階主題（簡述）

- **TimescaleDB 優化**
  - 將大量歷史遙測寫入 TimescaleDB hypertable。
  - 針對 `(deviceId, featureName, createdAt)` 建立複合索引，提升範圍查詢效能。

- **MQTT 安全性**
  - 使用憑證與帳密保護 MQTT broker。
  - 設備配對成功後，才會建立對應的 MQTT 帳號與權限 (設備端獨立專屬訪問權限)。

- **擴展性**
  - 規則引擎與遙測儲存已與 UI 解耦，可延伸到 Web、Mobile、甚至第三方系統。
---

## 後續建議

- 依實際部署環境調整 `config/*.yaml`（資料庫位址、Redis、MQTT 憑證）。
- 針對高頻感測點，逐步將歷史查詢切換至 TimescaleDB 並使用連續聚合（Continuous Aggregates）。
- 建立更多儀表板 Widget（例如多設備比較、Top-N 排行等），充分利用歷史遙測資料。

---

## Demo

### Auth Login

> **前置需求**：需先完成 [Google 登入設定](#4-google-登入設定google_client_secretjson)，將 `google_client_secret.json` 放置於 `synclinkiotapp_server/config/` 後，Google 登入按鈕才會正常運作。

<img width="400" height="600" alt="mb_dashboard" src="https://github.com/user-attachments/assets/d22751b6-911c-4a44-bf10-46cd3770250a" />
<img width="501" height="573" alt="auth_signIn" src="https://github.com/user-attachments/assets/6a8afb16-2e2b-4fe2-96f3-5c0271b20c2a" />
<img width="493" height="636" alt="auth_signUp" src="https://github.com/user-attachments/assets/267f4720-3c89-4f0b-8eb4-d09fe1f3a338" />
<img width="467" height="166" alt="email_register_and_verify" src="https://github.com/user-attachments/assets/a661543f-ad79-4b38-b90b-b897ef2c52c8" />

### Dashboard

<img width="365" height="799" alt="截圖 2026-02-28 20 13 42" src="https://github.com/user-attachments/assets/4064122a-21a8-4c01-81e9-390cf52a7da0" />
<img width="351" height="409" alt="截圖 2026-02-28 20 15 34" src="https://github.com/user-attachments/assets/dcf54831-2929-431b-86d4-130d4bc72b09" />
<img width="366" height="341" alt="截圖 2026-02-28 20 16 10" src="https://github.com/user-attachments/assets/2449b761-0198-40b3-996a-7ca3fa60c343" />

### Device Pair

<img width="503" height="305" alt="02-finish_pair" src="https://github.com/user-attachments/assets/1e29f0bb-56f6-4ba2-a188-12c874231693" />
<img width="501" height="433" alt="01-products_options" src="https://github.com/user-attachments/assets/12ddcb18-8bfe-413e-8441-2ffe74b139ec" />
<img width="502" height="510" alt="00-device_register" src="https://github.com/user-attachments/assets/4f8e0e60-6149-4a0a-8b55-e6be6653570d" />

### Settings

<img width="501" height="628" alt="subscription" src="https://github.com/user-attachments/assets/27f991e6-ed96-4880-ae19-a872859f394f" />
<img width="501" height="467" alt="style" src="https://github.com/user-attachments/assets/2800895a-bb5f-4572-a63c-795e0354bd27" />
<img width="494" height="901" alt="setting_page" src="https://github.com/user-attachments/assets/07617cf0-8fdc-4544-b92d-b390778e9973" />

### Rule Engine

#### Add Rules

<img width="499" height="445" alt="add_rules" src="https://github.com/user-attachments/assets/d879a0a5-bf58-452a-844f-4859015ade1e" />

#### Manual Tasks

<img width="503" height="434" alt="add_edit_manual_task_page" src="https://github.com/user-attachments/assets/8b03a58b-7e71-450e-a251-0a381edd2f53" />

#### Schedule

<img width="495" height="303" alt="rule_schedule" src="https://github.com/user-attachments/assets/eb0e982f-77b4-44a3-a576-457c2cf999aa" />
<img width="502" height="399" alt="add_edit_schedule_page" src="https://github.com/user-attachments/assets/e330767e-2672-4210-945a-227a85837d29" />
<img width="494" height="812" alt="schedule_timer_options" src="https://github.com/user-attachments/assets/40469848-3118-4d87-aeea-1e8baac63b3b" />
<img width="497" height="480" alt="weekend_detail_setting" src="https://github.com/user-attachments/assets/35d9e39e-8233-4d76-9991-f29c73a77a00" />

#### Sensor Trigger

<img width="493" height="230" alt="rule_sensor_trigger" src="https://github.com/user-attachments/assets/1743ad3b-150e-4cf2-94af-4b0e7ba65174" />
<img width="498" height="636" alt="sensor_options" src="https://github.com/user-attachments/assets/f9d0017c-7f5f-4c2c-a1ec-c7f066f36e38" />
<img width="504" height="651" alt="logic_operator" src="https://github.com/user-attachments/assets/8114765c-8df9-41d0-8a5b-44078ce82239" />
<img width="498" height="631" alt="add_and_edit_page" src="https://github.com/user-attachments/assets/b4bf1717-0b6c-460a-8e10-6c39190c2050" />
<img width="502" height="503" alt="actuator_options" src="https://github.com/user-attachments/assets/2753bee6-32f1-41be-b962-5468a986f9e2" />

#### Timer

<img width="492" height="226" alt="rule_timer" src="https://github.com/user-attachments/assets/cf8531f4-481d-4a20-adc9-2901b958e53c" />
<img width="501" height="436" alt="add_edit_timer_page" src="https://github.com/user-attachments/assets/c44d78fc-0236-48b7-a020-75ddbad822e3" />

### AI Assistant (Google Gemini-2.5-flash Test)

<img width="369" height="734" alt="截圖 2026-02-28 20 18 06" src="https://github.com/user-attachments/assets/3c24784b-e3dd-40fb-9452-38174a371711" />

### Server Log

<img width="739" height="260" alt="server_log" src="https://github.com/user-attachments/assets/d4f8c5e5-6f47-4558-81e3-ebbe4bedb79f" />

### MQTT Log

#### Rule - Future Call: Perform MQTT operations based on Rule Enginee conditions (Redis DB)

<img width="953" height="287" alt="mqtt_log" src="https://github.com/user-attachments/assets/ffdbd5e5-d053-4998-9b7f-e398c9b49c8f" />

#### User publishes command, device returns status

<img width="737" height="95" alt="截圖 2026-02-28 20 26 57" src="https://github.com/user-attachments/assets/ac192d38-9c18-4270-ae06-234b8b9adff3" />

#### Simulator Data from Embedded Device

<img width="746" height="109" alt="截圖 2026-02-28 20 27 05" src="https://github.com/user-attachments/assets/3a849e60-672c-4e6b-bf40-2d0d781bb138" />

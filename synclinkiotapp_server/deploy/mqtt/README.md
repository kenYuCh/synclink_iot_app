# 本地 MQTT Broker

供設備註冊成功後連線使用；Docker 內為 Eclipse Mosquitto。

**完整操作手冊**（帳戶建立、憑證建立、撤銷、屏蔽等）：請見 [document/mqtt_manual.md](../document/mqtt_manual.md)。

- **1883**：MQTT 僅帳密  
- **8884 / 8084**：MQTTS / WSS **僅帳密**（設備/App 登入用，無須客戶端憑證）  
- **8883 / 8083**：MQTTS / WSS **mTLS**（須客戶端憑證 + 帳密，CN 當使用者名稱）

## 首次使用：產生 TLS 憑證與密碼檔

在專案根目錄依序執行一次：

```bash
# 1. TLS 憑證（MQTTS 用）；有效天數可設環境變數 MQTT_CERT_DAYS（預設 3650，約 10 年）
chmod +x scripts/mqtts/gen-mqtt-certs.sh
MQTT_CERT_DAYS=3650 ./scripts/mqtts/gen-mqtt-certs.sh   # 或直接 ./scripts/mqtts/gen-mqtt-certs.sh

# 2. GM 密碼檔（1883 / 8884 / 8084 登入用）
chmod +x scripts/mqtts/gen-mqtt-passwd.sh
./scripts/mqtts/gen-mqtt-passwd.sh
```

- 憑證產出於 `deploy/mqtt/certs/`（勿提交 `*.key`）。
- 密碼檔產出於 `deploy/mqtt/passwd`；預設帳號 **gm**、密碼 **GM_Mqtt_Pass123**（可透過環境變數 `MQTT_GM_USER` / `MQTT_GM_PASSWORD` 覆寫後再執行腳本）。勿提交 `passwd` 至版控。

**3. 客戶端憑證（mTLS，8883/8083 用）**

每個要連 8883 或 8083 的客戶端需有一張由你 CA 簽發的憑證：

```bash
chmod +x scripts/mqtts/gen-mqtt-client-cert.sh
./scripts/mqtts/gen-mqtt-client-cert.sh <client_name> [password]
```

- 例：`./scripts/mqtts/gen-mqtt-client-cert.sh mydevice MyPass123` 會產生 `deploy/mqtt/certs/clients/mydevice/client.crt`、`client.key`，並將 `mydevice` 與密碼寫入 passwd。
- 未給密碼時會產生隨機密碼並印出，請妥善保存。
- 提供給該客戶端的三個檔案：**ca.crt**（信任 Broker）、**client.crt**、**client.key**；連線時再填密碼（與腳本寫入 passwd 者相同）。
- 若要以 **GM 帳號**連 8883/8083，請執行一次：`./scripts/mqtts/gen-mqtt-client-cert.sh gm GM_Mqtt_Pass123`，之後用產生的 `clients/gm/client.crt`、`client.key` 與密碼連線。

## 啟動

```bash
docker compose up -d mqtt
```

- **1883**：MQTT（非加密），對外映射 `MQTT_PORT_1883`（預設 1883）
- **8883**：MQTTS mTLS，對外映射 `MQTT_BROKER_PORT_MTLS`（預設 8883）
- **8884**：MQTTS 僅帳密（設備/App 登入用），對外映射 `MQTT_BROKER_PORT`（預設 8884）
- **8083**：WSS mTLS，對外映射 `MQTT_WSS_PORT_MTLS`（預設 8083）
- **8084**：WSS 僅帳密，對外映射 `MQTT_WSS_PORT`（預設 8084）

**僅帳密登入**：使用 **8884**（MQTTS）或 **8084**（WSS），只需 ca.crt + 帳密，無須客戶端憑證。設備註冊 API 回傳的 port 預設為 8884。  
**mTLS**：使用 **8883** 或 **8083** 時須出示客戶端憑證，Broker 以憑證 CN 當使用者名稱並查 passwd。

本機設備/App 登入時使用 `localhost:8884`（MQTTS）或 `wss://localhost:8084/mqtt`（WSS）。

**若 8883/8083 啟動報錯缺少 `crl.pem`**：請在專案根目錄執行一次 `./scripts/mqtts/init-mqtt-crl.sh` 產生空 CRL，再重啟 Mosquitto。

## 驗證（需 GM 帳密）

```bash
# 1883（帳密）
mosquitto_sub -h localhost -p 1883 -t "devices/+/telemetry" -v -u gm -P GM_Mqtt_Pass123

# 8884（MQTTS 僅帳密，設備/App 登入用）
mosquitto_sub -h localhost -p 8884 -t "devices/+/telemetry" -v \
  --cafile deploy/mqtt/certs/ca.crt -u gm -P GM_Mqtt_Pass123

# 8883（MQTTS + mTLS：須客戶端憑證 + 帳密）
mosquitto_sub -h localhost -p 8883 -t "devices/+/telemetry" -v \
  --cafile deploy/mqtt/certs/ca.crt \
  --cert deploy/mqtt/certs/clients/<client_name>/client.crt \
  --key deploy/mqtt/certs/clients/<client_name>/client.key \
  -u <client_name> -P <該客戶端在 passwd 的密碼>

# 8084（WSS 僅帳密）：wss://localhost:8084/mqtt，CA + 帳密即可
# 8083（WSS + mTLS）：wss://localhost:8083/mqtt，須 CA / 用戶憑證 / 用戶私鑰及帳密
```

## 讓他人連到你的 MQTTS / WSS：要提供哪些憑證？

你**只需要提供一個檔案**給對方，讓他們在客戶端「信任」你的 Broker：

| 提供給對方 | 用途 | 說明 |
|------------|------|------|
| **ca.crt** | 信任你的 Broker | 憑證目錄：`deploy/mqtt/certs/ca.crt` |

**為什麼是 ca.crt？**

- MQTTS/WSS 連線時，**Broker 會出示 server.crt**（伺服器憑證）。
- server.crt 是由 **CA（ca.crt 對應的私鑰）** 簽署的。
- 對方在客戶端**匯入或指定信任 ca.crt** 後，TLS 會用這支 CA 驗證你的 server.crt，連線就不會報「不受信任的憑證」。

**請勿提供給他人：**

- **server.crt**：留在你伺服器即可，不需給客戶端。
- **server.key**、**ca.key**：私鑰，絕對不可外流。

**對方需要自己準備的：**

- **連線位址**：你的 Broker 對外 IP 或網域 + 埠（例如 `your-host:8883` 或 `wss://your-host:8083/mqtt`）。
- **帳密**：你要給他們的 MQTT 帳號與密碼（例如 GM 帳密，或你另外在 passwd 裡新增的帳號）。

**對方客戶端怎麼設定（概念）：**

- **MQTTS 僅帳密 (8884)**：Broker 填 `your-host`、埠 `8884`、TLS 開啟；信任 **ca.crt**；username/password 填你提供的帳密。
- **WSS 僅帳密 (8084)**：URL 填 `wss://your-host:8084/mqtt`；信任 ca.crt；username/password 填你提供的帳密。
- **mTLS (8883/8083)**：須另備客戶端憑證（client.crt + client.key），CN 對應 passwd 帳密。

---

## 能否避免別人「跳過驗證」登入 MQTTS？

**「跳過驗證」是客戶端自己的選擇，伺服器無法強制對方一定要驗證憑證。** 但你可以靠「認證」與「雙重驗證」把關：

### 1. 目前防護：帳密認證

- 你已設定 **allow_anonymous false** + **password_file**，所以：
  - 對方就算在客戶端勾選「略過憑證驗證」或「接受自簽」，**仍必須有正確的 MQTT 帳號與密碼**才能通過 Broker 認證、訂閱/發布。
  - 沒有帳密的人，無法「登入」使用你的 MQTT，頂多只是 TLS 連線沒在做伺服器身分驗證（風險在對方，不在你）。

### 2. mTLS 已啟用（8883 / 8083）

**8883 與 8083 已設定 require_certificate true + use_identity_as_username true**：

- 連線時**必須出示由你 CA 簽發的客戶端憑證**（client.crt + client.key），Broker 以憑證 **CN** 當 MQTT 使用者名稱並查 passwd 密碼。
- 僅有帳密、沒有客戶端憑證者無法完成 TLS 握手；即使對方在客戶端「跳過伺服器驗證」，沒有你核發的 **client.crt + client.key** 仍無法連上 8883/8083。
- 新增客戶端：執行 `./scripts/mqtts/gen-mqtt-client-cert.sh <client_name> [password]`，將產生的 ca.crt、client.crt、client.key 與密碼提供給該客戶端。

---

## 讓已發佈的憑證失效 / 屏蔽已註冊使用者

### 1. 讓 mTLS 客戶端憑證失效（CRL）

8883/8083 已設定 **crlfile**，撤銷後的憑證將無法連線：

```bash
# 首次若尚未有 crl.pem（Mosquitto 報錯缺少 crl.pem），先產生空 CRL
./scripts/mqtts/init-mqtt-crl.sh

# 撤銷某客戶端憑證（加入 CRL）
./scripts/mqtts/revoke-mqtt-client-cert.sh <client_name>

# 撤銷並同時從 passwd 移除該帳號（避免同一 CN 以新密碼重加）
./scripts/mqtts/revoke-mqtt-client-cert.sh -r <client_name>
```

撤銷後請重啟 Mosquitto：`docker compose restart mqtt`。

### 2. 僅屏蔽 MQTT 帳號（不撤銷憑證）

若只要讓某帳號無法登入（1883/8884/8084 帳密；8883/8083 以 CN 當 username 查 passwd，移除後亦無法登入）：

```bash
./scripts/mqtts/revoke-mqtt-user.sh <username>
```

### 3. 設備停用（後端 API）

已綁定的設備可透過 API 設為 **suspended**，該設備之後呼叫 `/api/v1/devices/auth` 將回傳「設備已停用」且不再核發 JWT/MQTT 密碼。僅設備擁有者（User JWT）可操作：

```bash
# 停用設備（需 User JWT）
curl -X PATCH http://localhost:8080/api/v1/devices/{sn}/status \
  -H "Authorization: Bearer <USER_JWT>" \
  -H "Content-Type: application/json" \
  -d '{"status": "suspended"}'

# 恢復
curl -X PATCH ... -d '{"status": "active"}'
```

詳見 `document/device_api.md`。

---

## 注意

- 設備註冊成功後由 API 核發的 MQTT 帳密（username=SN、password=device_secret）與此 GM 帳戶無關；GM 帳戶供管理/測試（如本機 mosquitto_sub）使用。
- 生產環境可改用 EMQX + Redis 認證（見 document/device_api.md）。

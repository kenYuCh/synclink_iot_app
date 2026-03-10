# 設備配對流程實作說明 (device_paired.md)

## 完成項目

### 後端 API (DeviceProvisionEndpoint)

依 device_paired.md 與 device_biinding_note.md 實作以下方法：

| 方法 | 說明 | 呼叫方 |
|------|------|--------|
| `requestPairingToken(sn, modelName)` | 【授權】產生臨時 Pairing Token，有效 10 分鐘 | 前端 App（已登入） |
| `activateDevice(sn, token)` | 【綁定】設備連網後以 SN+Token 激活，回傳 MQTT 憑證 JSON | ESP32 設備 |
| `provision(sn, modelName, {parentDeviceId})` | 【直接配對】一次完成綁定並寫入 MQTT 憑證至 Redis | 前端 App |
| `getDeviceCredentials(sn)` | 取得已配對設備的 MQTT 憑證 JSON | 前端 App |

### 配對流程對應

**路徑 A/B（BLE / Wi-Fi AP）：**
1. 前端：`requestPairingToken(sn, modelName)` → 取得 token
2. 前端：經 BLE/Wi-Fi AP 將 token + Wi-Fi 帳密傳給設備
3. 設備：連網後呼叫 `activateDevice(sn, token)` → 取得 deviceSecret、mqttHost、mqttPort

**路徑 C（掃碼 / 直接）：**
1. 前端：`provision(sn, modelName)` → 建立設備
2. 前端：`getDeviceCredentials(sn)` → 取得 MQTT 憑證
3. 前端：經 Wi-Fi AP 將憑證傳給設備

### Redis 儲存

- `pairing:{token}`：Pairing Token 暫存（CacheValue，JSON），TTL 10 分鐘
- `mqtt_auth:{sn}`：設備 MQTT 密碼（CacheValue.stringValue），供 MQTT Broker 驗證用

### 新增檔案

- `lib/src/device/device_provision_service.dart`：`computeDeviceSecret`（HMAC-SHA256）、`getMqttBrokerConfig`
- `lib/models/device/pairing_token_payload.spy.yaml`：Protocol 類型（備用）
- `lib/models/device/device_activation_response.spy.yaml`：Protocol 類型（備用）

### 必要設定

- `config/passwords.yaml`：`mqttSecretPwdHashPepper`（HMAC 鹽值）
- 環境變數：`MQTT_BROKER_HOST`、`MQTT_BROKER_PORT`（預設 localhost:8884）

### MQTT Broker 認證（重要）

配對成功時，API 會自動將設備帳密寫入 Mosquitto passwd。須在 **Serverpod server 的執行環境** 設：

- **MQTT_DEPLOY_DIR**：`deploy/mqtt` 的 **絕對路徑**（給本機 Docker 掛載用）

**方式一：一行指令（推薦）**

```bash
cd synclinkiotapp_server
MQTT_DEPLOY_DIR="$(pwd)/deploy/mqtt" dart run bin/main.dart
```

**方式二：先 export 再執行**

```bash
cd synclinkiotapp_server
export MQTT_DEPLOY_DIR="$(pwd)/deploy/mqtt"   # 取得正確絕對路徑
dart run bin/main.dart
```

**取得路徑範例**（依你的專案位置調整）：
```bash
# 在 synclinkiotapp_server 目錄下執行，會印出正確路徑
cd synclinkiotapp_server && echo "MQTT_DEPLOY_DIR=$(pwd)/deploy/mqtt"
# 例：MQTT_DEPLOY_DIR=/Users/kenn/github_project/serverpod/synclinkiotapp/synclinkiotapp_server/deploy/mqtt
```

若未設定 `MQTT_DEPLOY_DIR`，配對仍會成功，但須手動將設備加入 passwd：

```bash
./scripts/mqtts/gen-mqtt-passwd.sh -u SN_MOCK_001 -P <從API回傳的password>
docker compose restart mqtt
```

- **8884**：MQTTS 僅帳密（設備用），`mqttsUrl` 使用此 port
- **8883**：MQTTS mTLS，須客戶端憑證，不適用單純帳密登入

## MQTTS 連線模組

Server 端以 MQTTS（8884，帳密）連線至 Broker，用於發布命令、訂閱遙測等。

**位置**：`lib/src/mqtts/`

| 檔案 | 說明 |
|------|------|
| `mqtts_connection_service.dart` | 連線、發布、訂閱、取消訂閱 |
| `mqtts_config.dart` | CA 憑證路徑、SecurityContext |
| `mqtts_module.dart` | Barrel export |

**用法**：

```dart
import 'package:synclinkiotapp_server/src/mqtts/mqtts_module.dart';

final svc = MqttsConnectionService();

// 連線（使用 getMqttBrokerConfig 的 host/port）
await svc.connect(username: 'gm', password: 'GM_Mqtt_Pass123');

// 發布命令（Topic 結構依 .cursorrules）
svc.publish('devices/SN001/cmd/set', '{"relay1":1}');

// 訂閱遙測
final stream = svc.subscribe('devices/SN001/telemetry');
stream.listen((payload) => print('telemetry: $payload'));

// 取消訂閱
svc.unsubscribe('devices/SN001/telemetry');

// 新增 MQTTS 帳密（寫入 passwd）
await addMqttCredentials('new_user', 'new_pass');

// 斷線
svc.disconnect();
```

**環境變數**：與 device_provision 相同，需 `MQTT_DEPLOY_DIR`（CA 憑證路徑）與 `MQTT_BROKER_HOST` / `MQTT_BROKER_PORT`。

---

## 執行 serverpod generate

更新 protocol 與 client 後，請執行：

```bash
cd synclinkiotapp
serverpod generate
```

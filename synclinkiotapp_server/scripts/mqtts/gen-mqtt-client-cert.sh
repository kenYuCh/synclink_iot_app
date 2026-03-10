#!/usr/bin/env bash
# 為 MQTT Broker 產生客戶端憑證（mTLS）
# 用法: ./scripts/mqtts/gen-mqtt-client-cert.sh <client_name> [password]
# 產出: deploy/mqtt/certs/clients/<client_name>/client.crt, client.key；並將該帳號加入 passwd
# 憑證有效天數：環境變數 MQTT_CERT_DAYS（預設 3650，約 10 年）

set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
[ -d "$ROOT_DIR/deploy/mqtt" ] || ROOT_DIR="$(cd "$SCRIPT_DIR/../../.." && pwd)"
CERTS_DIR="$ROOT_DIR/deploy/mqtt/certs"
PASSWD_FILE="$ROOT_DIR/deploy/mqtt/passwd"
CERT_DAYS="${MQTT_CERT_DAYS:-3650}"

CLIENT_NAME="${1:?用法: $0 <client_name> [password]}"
CLIENT_PASSWORD="${2:-${MQTT_CLIENT_PASSWORD}}"

if [ -z "$CLIENT_PASSWORD" ]; then
  CLIENT_PASSWORD=$(openssl rand -hex 12)
  echo "未提供密碼，已產生隨機密碼（請妥善保存）：$CLIENT_PASSWORD"
fi

if [ ! -f "$CERTS_DIR/ca.crt" ] || [ ! -f "$CERTS_DIR/ca.key" ]; then
  echo "錯誤：請先執行 ./scripts/mqtts/gen-mqtt-certs.sh 產生 CA 與伺服器憑證。"
  exit 1
fi

CLIENT_DIR="$CERTS_DIR/clients/$CLIENT_NAME"
mkdir -p "$CLIENT_DIR"
cd "$CLIENT_DIR"

# 客戶端金鑰與 CSR（CN = client_name，Broker 用此當 MQTT 使用者名稱）
openssl genrsa -out client.key 2048
openssl req -new -key client.key -out client.csr -subj "/CN=$CLIENT_NAME"
openssl x509 -req -in client.csr -CA "$CERTS_DIR/ca.crt" -CAkey "$CERTS_DIR/ca.key" -CAcreateserial \
  -out client.crt -days "$CERT_DAYS"
rm -f client.csr

chmod 644 client.crt
chmod 600 client.key 2>/dev/null || true

# 將此客戶端加入 passwd（use_identity_as_username 時 Broker 用 CN 當 username 查密碼）
if [ -f "$PASSWD_FILE" ]; then
  docker run --rm -v "$ROOT_DIR/deploy/mqtt:/data" eclipse-mosquitto:2.0 \
    mosquitto_passwd -b /data/passwd "$CLIENT_NAME" "$CLIENT_PASSWORD"
else
  echo "警告：$PASSWD_FILE 不存在，請先執行 ./scripts/mqtts/gen-mqtt-passwd.sh。"
  echo "之後可手動加入此客戶端：mosquitto_passwd -b passwd $CLIENT_NAME <密碼>"
fi

echo ""
echo "客戶端憑證已產生於: $CLIENT_DIR（有效天數: $CERT_DAYS）"
echo "  提供給該客戶端的三個檔案："
echo "    1. ca.crt       -> $CERTS_DIR/ca.crt（信任你的 Broker）"
echo "    2. client.crt   -> $CLIENT_DIR/client.crt"
echo "    3. client.key   -> $CLIENT_DIR/client.key"
echo "  MQTT 連線時："
echo "    - 信任/CA 憑證：ca.crt"
echo "    - 用戶憑證：client.crt"
echo "    - 用戶私鑰：client.key"
echo "    - 使用者名稱：（留空或填 $CLIENT_NAME，Broker 以憑證 CN 為準）"
echo "    - 密碼：$CLIENT_PASSWORD"
echo "請勿將 client.key 或密碼提交至版控。"


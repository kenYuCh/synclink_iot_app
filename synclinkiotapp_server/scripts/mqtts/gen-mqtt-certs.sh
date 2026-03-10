#!/usr/bin/env bash
# 為本地 MQTT Broker（Mosquitto）產生自簽 TLS 憑證（MQTTS 8883）
# 執行一次即可，產出於 deploy/mqtt/certs/
# 憑證有效天數：環境變數 MQTT_CERT_DAYS（預設 3650，約 10 年）

set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
[ -d "$ROOT_DIR/deploy/mqtt" ] || ROOT_DIR="$(cd "$SCRIPT_DIR/../../.." && pwd)"
CERTS_DIR="$ROOT_DIR/deploy/mqtt/certs"
CERT_DAYS="${MQTT_CERT_DAYS:-3650}"
mkdir -p "$CERTS_DIR"
cd "$CERTS_DIR"

# CA（若已存在則不覆寫，保留既有客戶端憑證有效）
if [[ ! -f ca.key || ! -f ca.crt ]]; then
  openssl genrsa -out ca.key 2048
  openssl req -new -x509 -days "$CERT_DAYS" -key ca.key -out ca.crt \
    -subj "/CN=AIoT Local MQTT CA"
fi

# Server（localhost / 127.0.0.1）— SAN 必填，否則用 IP 連線會報 ERR_TLS_CERT_ALTNAME_INVALID
openssl genrsa -out server.key 2048
openssl req -new -key server.key -out server.csr \
  -subj "/CN=localhost"
openssl x509 -req -in server.csr -CA ca.crt -CAkey ca.key -CAcreateserial \
  -out server.crt -days "$CERT_DAYS" \
  -extfile server-ext.cnf -extensions san
rm -f server.csr

chmod 644 ca.crt server.crt
chmod 600 ca.key server.key 2>/dev/null || true

# 初始化 CRL（空）供 Mosquitto crlfile 使用；之後可用 scripts/mqtts/revoke-mqtt-client-cert.sh 撤銷憑證
if [ -f "$CERTS_DIR/openssl-ca.cnf" ]; then
  mkdir -p "$CERTS_DIR/newcerts"
  [ -f "$CERTS_DIR/index.txt" ] || touch "$CERTS_DIR/index.txt"
  [ -f "$CERTS_DIR/serial" ] || echo "01" > "$CERTS_DIR/serial"
  (cd "$CERTS_DIR" && openssl ca -config openssl-ca.cnf -gencrl -out crl.pem -batch 2>/dev/null) || true
fi

echo "MQTT TLS 憑證已產生於: $CERTS_DIR（有效天數: $CERT_DAYS）"
echo "  ca.crt, ca.key, server.crt, server.key"
echo "請勿將 *.key 提交至版控。"


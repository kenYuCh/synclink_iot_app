#!/usr/bin/env bash
# 初始化 MQTT CRL（空），使 Mosquitto 8883/8083 的 crlfile 可正常啟動
# 已有憑證但未跑過 gen-mqtt-certs 時，若啟動報錯缺少 crl.pem，執行此腳本一次即可

set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
[ -d "$ROOT_DIR/deploy/mqtt" ] || ROOT_DIR="$(cd "$SCRIPT_DIR/../../.." && pwd)"
CERTS_DIR="$ROOT_DIR/deploy/mqtt/certs"

if [ ! -f "$CERTS_DIR/openssl-ca.cnf" ] || [ ! -f "$CERTS_DIR/ca.key" ]; then
  echo "錯誤：請先執行 ./scripts/mqtts/gen-mqtt-certs.sh 產生 CA 與憑證。"
  exit 1
fi

mkdir -p "$CERTS_DIR/newcerts"
[ -f "$CERTS_DIR/index.txt" ] || touch "$CERTS_DIR/index.txt"
[ -f "$CERTS_DIR/serial" ] || echo "01" > "$CERTS_DIR/serial"

cd "$CERTS_DIR"
openssl ca -config openssl-ca.cnf -gencrl -out crl.pem -batch

echo "已產生 CRL: $CERTS_DIR/crl.pem（目前為空，可用 scripts/mqtts/revoke-mqtt-client-cert.sh 撤銷憑證）"
echo "請重啟 Mosquitto：docker compose restart mqtt"


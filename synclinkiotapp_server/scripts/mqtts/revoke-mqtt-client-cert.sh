#!/usr/bin/env bash
# 撤銷 MQTT 客戶端憑證（加入 CRL），使該憑證無法再連 8883/8083（mTLS）
# 用法: ./scripts/mqtts/revoke-mqtt-client-cert.sh <client_name>
# 可選：同時從 passwd 移除該帳號（避免同一 CN 以新密碼重加），加 -r 即移除
# 例: ./scripts/mqtts/revoke-mqtt-client-cert.sh gm
#     ./scripts/mqtts/revoke-mqtt-client-cert.sh -r gm

set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
[ -d "$ROOT_DIR/deploy/mqtt" ] || ROOT_DIR="$(cd "$SCRIPT_DIR/../../.." && pwd)"
CERTS_DIR="$ROOT_DIR/deploy/mqtt/certs"
PASSWD_FILE="$ROOT_DIR/deploy/mqtt/passwd"

REMOVE_FROM_PASSWD=false
if [ "$1" = "-r" ]; then
  REMOVE_FROM_PASSWD=true
  shift
fi

CLIENT_NAME="${1:?用法: $0 [-r] <client_name>}"

CLIENT_CRT="$CERTS_DIR/clients/$CLIENT_NAME/client.crt"
if [ ! -f "$CLIENT_CRT" ]; then
  echo "錯誤：找不到客戶端憑證 $CLIENT_CRT"
  exit 1
fi

if [ ! -f "$CERTS_DIR/ca.crt" ] || [ ! -f "$CERTS_DIR/ca.key" ]; then
  echo "錯誤：找不到 CA（ca.crt / ca.key），請先執行 ./scripts/mqtts/gen-mqtt-certs.sh"
  exit 1
fi

# 確保 CRL 所需檔案存在（openssl ca 用）
mkdir -p "$CERTS_DIR/newcerts"
[ -f "$CERTS_DIR/index.txt" ] || touch "$CERTS_DIR/index.txt"
[ -f "$CERTS_DIR/serial" ] || echo "01" > "$CERTS_DIR/serial"

cd "$CERTS_DIR"

# 撤銷憑證（寫入 index.txt）。若當初用 x509 簽發，憑證不在 index，改為手動加入一筆 R 列
if ! openssl ca -config openssl-ca.cnf -revoke "clients/$CLIENT_NAME/client.crt" -batch 2>/dev/null; then
  SERIAL=$(openssl x509 -in "clients/$CLIENT_NAME/client.crt" -noout -serial | sed 's/serial=//' | tr 'a-f' 'A-F')
  REVOKE_Z=$(date -u +%y%m%d%H%M%SZ)
  EXPIRY_Z="991231235959Z"
  echo "R	$EXPIRY_Z	$REVOKE_Z	$SERIAL	unknown	/CN=$CLIENT_NAME" >> index.txt
fi

# 產生 CRL
openssl ca -config openssl-ca.cnf -gencrl -out crl.pem -batch 2>/dev/null || \
  openssl ca -config openssl-ca.cnf -gencrl -out crl.pem

echo "已將 $CLIENT_NAME 加入 CRL，並產出 crl.pem。"
echo "請重啟 Mosquitto 以載入新 CRL：docker compose restart mqtt"

if [ "$REMOVE_FROM_PASSWD" = true ] && [ -f "$PASSWD_FILE" ]; then
  if command -v mosquitto_passwd &>/dev/null; then
    mosquitto_passwd -D "$PASSWD_FILE" "$CLIENT_NAME" 2>/dev/null || true
  else
    docker run --rm -v "$ROOT_DIR/deploy/mqtt:/data" eclipse-mosquitto:2.0 \
      mosquitto_passwd -D /data/passwd "$CLIENT_NAME" 2>/dev/null || true
  fi
  echo "已從 passwd 移除使用者: $CLIENT_NAME"
fi


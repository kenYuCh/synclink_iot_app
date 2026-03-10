#!/usr/bin/env bash
# 產生 MQTT Broker 密碼檔
# 用法：
#   1. 初始建立 GM 帳戶：./gen-mqtt-passwd.sh（或設 MQTT_GM_USER / MQTT_GM_PASSWORD）
#   2. 新增其他帳戶：   ./gen-mqtt-passwd.sh -u <username> -P <password>

set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
[ -d "$ROOT_DIR/deploy/mqtt" ] || ROOT_DIR="$(cd "$SCRIPT_DIR/../../.." && pwd)"
MQTT_DIR="$ROOT_DIR/deploy/mqtt"
PASSWD_FILE="$MQTT_DIR/passwd"

# 解析 -u / -P 參數
CUSTOM_USER=""
CUSTOM_PASS=""
while [[ $# -gt 0 ]]; do
  case $1 in
    -u) CUSTOM_USER="$2"; shift 2 ;;
    -P) CUSTOM_PASS="$2"; shift 2 ;;
    *) shift ;;
  esac
done

mkdir -p "$MQTT_DIR"

if [ -n "$CUSTOM_USER" ] && [ -n "$CUSTOM_PASS" ]; then
  # 新增自訂帳戶（append，不加 -c）
  if [ ! -f "$PASSWD_FILE" ]; then
    echo "錯誤：passwd 不存在，請先執行 ./gen-mqtt-passwd.sh 建立初始 GM 帳戶。"
    exit 1
  fi
  docker run --rm -v "$MQTT_DIR:/data" eclipse-mosquitto:2.0 \
    mosquitto_passwd -b /data/passwd "$CUSTOM_USER" "$CUSTOM_PASS"
  echo "已將 $CUSTOM_USER 加入 passwd。"
else
  # 建立／覆寫 GM 帳戶
  MQTT_GM_USER="${MQTT_GM_USER:-gm}"
  MQTT_GM_PASSWORD="${MQTT_GM_PASSWORD:-GM_Mqtt_Pass123}"
  docker run --rm -v "$MQTT_DIR:/data" eclipse-mosquitto:2.0 \
    mosquitto_passwd -b -c /data/passwd "$MQTT_GM_USER" "$MQTT_GM_PASSWORD"
  echo "MQTT 密碼檔已產生於: $PASSWD_FILE"
  echo "  帳號: $MQTT_GM_USER  密碼: (已設定)"
  echo "  1883 / 8884 連線時請使用: -u $MQTT_GM_USER -P <密碼>"
fi

chmod 600 "$PASSWD_FILE"
echo "請勿將 passwd 提交至版控。"


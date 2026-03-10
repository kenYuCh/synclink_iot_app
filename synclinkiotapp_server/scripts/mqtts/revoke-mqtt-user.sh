#!/usr/bin/env bash
# 從 MQTT passwd 移除使用者（屏蔽已註冊的 MQTT 帳號）
# 用法: ./scripts/mqtts/revoke-mqtt-user.sh <username>
# 效果：該帳號無法再以帳密登入 1883/8884/8084；若為 mTLS 客戶端（CN=username），亦無法登入 8883/8083（Broker 以 CN 當 username 查 passwd）

set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
[ -d "$ROOT_DIR/deploy/mqtt" ] || ROOT_DIR="$(cd "$SCRIPT_DIR/../../.." && pwd)"
PASSWD_FILE="$ROOT_DIR/deploy/mqtt/passwd"

USERNAME="${1:?用法: $0 <username>}"

if [ ! -f "$PASSWD_FILE" ]; then
  echo "錯誤：$PASSWD_FILE 不存在。"
  exit 1
fi

# Mosquitto 沒有內建「刪除使用者」指令，需用 mosquitto_passwd -D（需 Docker 或本機有 mosquitto_passwd）
if command -v mosquitto_passwd &>/dev/null; then
  mosquitto_passwd -D "$PASSWD_FILE" "$USERNAME" || true
else
  docker run --rm -v "$ROOT_DIR/deploy/mqtt:/data" eclipse-mosquitto:2.0 \
    mosquitto_passwd -D /data/passwd "$USERNAME" || true
fi

echo "已從 passwd 移除使用者: $USERNAME"
echo "該帳號將無法再登入 MQTT（1883/8884/8084 帳密；8883/8083 若 CN 為此名亦無法登入）。"


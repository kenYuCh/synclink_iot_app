#!/usr/bin/env bash
# 啟動 Serverpod server（含 MQTT passwd 自動同步）
# 配對成功時會自動將設備帳密寫入 deploy/mqtt/passwd

cd "$(dirname "$0")"
export MQTT_DEPLOY_DIR="$(pwd)/deploy/mqtt"
# MQTT Broker（預設 192.168.1.133；覆寫：MQTT_BROKER_HOST=其他 ./run_server.sh）
export MQTT_BROKER_HOST="${MQTT_BROKER_HOST:-192.168.1.133}"
export MQTT_BROKER_PORT="${MQTT_BROKER_PORT:-8884}"
# 自簽憑證：設為 true 略過 Broker 憑證驗證（8884/8883 皆適用）
export MQTT_INSECURE_SKIP_VERIFY="${MQTT_INSECURE_SKIP_VERIFY:-true}"

# 使用 8884（僅帳密）較簡易；8883 mTLS 設 MQTT_USE_MTLS=true
export MQTT_USE_MTLS="${MQTT_USE_MTLS:-false}"
export MQTT_GM_USER="gm"
export MQTT_GM_PASSWORD="GM_Mqtt_Pass123"
export MQTT_TLS_INSECURE="${MQTT_TLS_INSECURE:-true}"
exec dart run bin/main.dart --apply-migrations "$@"

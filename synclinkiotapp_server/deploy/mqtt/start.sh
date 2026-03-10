#!/usr/bin/env sh
set -e

PASSWD_FILE="/mosquitto/config/passwd"
CONF_FILE="/mosquitto/config/mosquitto.conf"

if [ -f "$PASSWD_FILE" ]; then
  chmod 0700 "$PASSWD_FILE" 2>/dev/null || true
fi

mosquitto -c "$CONF_FILE" &
PID=$!

LAST_MTIME=""

while kill -0 "$PID" 2>/dev/null; do
  if [ -f "$PASSWD_FILE" ]; then
    MTIME=$(stat -c %Y "$PASSWD_FILE" 2>/dev/null || stat -f %m "$PASSWD_FILE" 2>/dev/null || echo "")
    if [ -n "$MTIME" ] && [ -n "$LAST_MTIME" ] && [ "$MTIME" != "$LAST_MTIME" ]; then
      kill -HUP "$PID" 2>/dev/null || true
    fi
    if [ -n "$MTIME" ]; then
      LAST_MTIME="$MTIME"
    fi
  fi
  sleep 2
done

wait "$PID"

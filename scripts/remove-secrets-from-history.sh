#!/bin/bash
# 從 Git 歷史中移除敏感檔案，解決 GitHub Push Protection 阻擋
# 使用前請先備份或確認無其他人協作此分支

set -e
cd "$(dirname "$0")/.."

echo "=== 從 Git 歷史移除 google_client_secret.json ==="

# 0. 備份敏感檔（腳本不會刪除本地檔案，但建議備份）
if [ -f synclinkiotapp_server/config/google_client_secret.json ]; then
  cp synclinkiotapp_server/config/google_client_secret.json /tmp/google_client_secret.json.bak
  echo "已備份至 /tmp/google_client_secret.json.bak"
fi

# 1. 若檔案仍在追蹤中，先移除追蹤（保留本地檔案）
git rm --cached synclinkiotapp_server/config/google_client_secret.json 2>/dev/null || true

# 2. 使用 filter-branch 從所有 commit 中移除
git filter-branch --force --index-filter \
  "git rm --cached --ignore-unmatch synclinkiotapp_server/config/google_client_secret.json" \
  --prune-empty --tag-name-filter cat -- --all

echo ""
echo "=== 完成。請執行以下指令推送（會改寫遠端歷史）： ==="
echo "  git push origin main --force"
echo ""
echo "⚠️  若遠端已有其他人 clone，請先通知他們重新 clone 或 rebase。"

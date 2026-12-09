#!/bin/bash
# 自動定位到腳本所在的目錄
cd "$(dirname "$0")"

echo "========================================="
echo "   🚀 正在自動同步教材到 GitHub...   "
echo "========================================="

# 1. 加入所有變更
git add .

# 2. 自動提交
COMMIT_MSG="update: 同步最新教材 ($(date +'%Y-%m-%d %H:%M'))"
git commit -m "$COMMIT_MSG"

# 3. 推送到 GitHub
git push origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "========================================="
    echo "   🎉 恭喜！同步成功！學生已可在線上練習。"
    echo "========================================="
else
    echo ""
    echo "❌ 同步過程出現問題，請檢查網路連線。"
fi

echo ""
echo "視窗將在 3 秒後自動關閉..."
sleep 3
exit

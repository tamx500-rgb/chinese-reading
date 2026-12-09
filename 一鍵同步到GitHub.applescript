tell application "Terminal"
    activate
    do script "cd \"/Users/louis071/我的雲端硬碟/AiAgent/115開學/國語教學/chinese-reading\" && git add . && git commit -m \"update: 同步最新教材 ($(date +'%Y-%m-%d %H:%M'))\" && git push origin main && echo '🎉 同步成功！視窗將在 3 秒後自動關閉...' && sleep 3 && exit"
end tell

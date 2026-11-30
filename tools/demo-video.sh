#!/bin/sh
# 備援影片草稿（#33）：把 e2e 的 Demo 截圖接成直式影片，每張停 4 秒，沒有聲音。
#   node tests/e2e.mjs --shots     先產生 tests/shots/demo-*.png
#   sh tools/demo-video.sh [輸出檔]  預設 tests/shots/demo-backup.mp4（不進版本控制）
# 需要 ffmpeg。真正的備援影片仍建議用手機錄螢幕並配上講稿。
set -e
ROOT=$(cd "$(dirname "$0")/.." && pwd)
OUT=${1:-"$ROOT/tests/shots/demo-backup.mp4"}
ls "$ROOT"/tests/shots/demo-[0-9]*.png > /dev/null
ffmpeg -y -loglevel error -framerate 1/4 -pattern_type glob -i "$ROOT/tests/shots/demo-[0-9]*.png" \
  -vf "scale=750:1624:force_original_aspect_ratio=decrease,pad=750:1624:(ow-iw)/2:(oh-ih)/2:white,format=yuv420p" \
  -r 30 -c:v libx264 -movflags +faststart "$OUT"
echo "已輸出 $OUT"

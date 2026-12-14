#!/usr/bin/env bash
# يخلط موسيقى (أو تعليق تاني) على فيديو جاهز من غير إعادة ترميز الصورة.
# الاستخدام: bash Video_Automation/mux_audio.sh in.mp4 music.mp3 out.mp4 [level]
set -euo pipefail

IN="${1:?الاستخدام: mux_audio.sh <video> <audio> <out> [level]}"
AUD="${2:?الاستخدام: mux_audio.sh <video> <audio> <out> [level]}"
OUT="${3:?الاستخدام: mux_audio.sh <video> <audio> <out> [level]}"
LEVEL="${4:-0.12}"

command -v ffmpeg >/dev/null || { echo "محتاج FFmpeg الأول"; exit 1; }

ffmpeg -hide_banner -y -i "$IN" -stream_loop -1 -i "$AUD" \
  -filter_complex "[1:a]volume=${LEVEL}[bg];[0:a][bg]amix=inputs=2:duration=first:dropout_transition=0[a]" \
  -map 0:v -map "[a]" \
  -c:v copy -c:a aac -b:a 192k -shortest "$OUT"

echo "تم: $OUT (مستوى الصوت الإضافي: $LEVEL)"

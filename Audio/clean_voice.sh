#!/usr/bin/env bash
# ينضّف تسجيل صوتي: شيل الضجيج والترددات الواطية، ويوحّد المستوى.
# الاستخدام: bash Audio/clean_voice.sh input.m4a output.wav
set -euo pipefail

IN="${1:?الاستخدام: clean_voice.sh <input> <output.wav>}"
OUT="${2:?الاستخدام: clean_voice.sh <input> <output.wav>}"

command -v ffmpeg >/dev/null || { echo "محتاج FFmpeg الأول"; exit 1; }

ffmpeg -hide_banner -y -i "$IN" \
  -af "highpass=f=80,lowpass=f=13000,afftdn=nf=-25,loudnorm=I=-16:TP=-1.5:LRA=11" \
  -ar 48000 -ac 1 -c:a pcm_s16le "$OUT"

echo "تم: $OUT"

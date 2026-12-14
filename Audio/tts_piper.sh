#!/usr/bin/env bash
# يحوّل ملف نص عربي لصوت WAV بـ Piper.
# الاستخدام: bash Audio/tts_piper.sh script/voice_text.txt audio/voice.wav ar_JO-kareem-medium.onnx [length_scale]
# length_scale أكبر = كلام أبطأ (1.0 عادي، 1.1 أهدى شوية)
set -euo pipefail

TXT="${1:?الاستخدام: tts_piper.sh <text.txt> <out.wav> <model.onnx> [length_scale]}"
OUT="${2:?الاستخدام: tts_piper.sh <text.txt> <out.wav> <model.onnx> [length_scale]}"
MODEL="${3:?الاستخدام: tts_piper.sh <text.txt> <out.wav> <model.onnx> [length_scale]}"
LEN="${4:-1.0}"

command -v piper >/dev/null || { echo "محتاج Piper: pip install piper-tts"; exit 1; }
[ -f "$MODEL" ] || { echo "ملف الصوت مش موجود: $MODEL (نزّله من https://huggingface.co/rhasspy/piper-voices)"; exit 1; }

piper --model "$MODEL" --length_scale "$LEN" --output_file "$OUT" < "$TXT"

echo "تم: $OUT"

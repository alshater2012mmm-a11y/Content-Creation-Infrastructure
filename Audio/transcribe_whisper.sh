#!/usr/bin/env bash
# يطلّع SRT عربي من ملف صوت.
# الاستخدام: bash Audio/transcribe_whisper.sh audio/voice.wav audio/voice.srt ar [model]
set -euo pipefail

IN="${1:?الاستخدام: transcribe_whisper.sh <audio> <out.srt> [language] [model]}"
OUT="${2:?الاستخدام: transcribe_whisper.sh <audio> <out.srt> [language] [model]}"
LANG="${3:-ar}"
MODEL="${4:-small}"

OUTDIR="$(dirname "$OUT")"
BASENAME="$(basename "${OUT%.srt}")"

command -v whisper >/dev/null || { echo "محتاج Whisper: pip install openai-whisper"; exit 1; }

whisper "$IN" \
  --language "$LANG" \
  --model "$MODEL" \
  --task transcribe \
  --output_format srt \
  --output_dir "$OUTDIR"

# whisper بيسمّي الملف على اسم الصوت، فبنظبط الاسم اللي طلبناه
SRC="$OUTDIR/$(basename "${IN%.*}").srt"
[ "$SRC" = "$OUT" ] || mv -f "$SRC" "$OUT"

echo "تم: $OUT"
echo "الخطوة الجاية: راجع الـSRT بالعين، وخلي كل سطر ٧ كلمات بالكتير."

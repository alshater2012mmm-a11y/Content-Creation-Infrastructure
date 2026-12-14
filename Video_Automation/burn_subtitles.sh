#!/usr/bin/env bash
# يحرق ترجمة عربية جوه الفيديو بخط Cairo.
# الاستخدام: bash Video_Automation/burn_subtitles.sh in.mp4 audio/voice.srt out.mp4 [fontsize] [marginV]
set -euo pipefail

IN="${1:?الاستخدام: burn_subtitles.sh <in.mp4> <subs.srt> <out.mp4> [fontsize] [marginV]}"
SRT="${2:?الاستخدام: burn_subtitles.sh <in.mp4> <subs.srt> <out.mp4> [fontsize] [marginV]}"
OUT="${3:?الاستخدام: burn_subtitles.sh <in.mp4> <subs.srt> <out.mp4> [fontsize] [marginV]}"
SIZE="${4:-16}"
MARGIN="${5:-90}"

command -v ffmpeg >/dev/null || { echo "محتاج FFmpeg الأول"; exit 1; }
[ -f "$SRT" ] || { echo "ملف الترجمة مش موجود: $SRT"; exit 1; }

if command -v fc-list >/dev/null && ! fc-list | grep -qi cairo; then
  echo "تنبيه: خط Cairo مش متثبت على الجهاز، الترجمة ممكن تطلع بخط مش حلو."
  echo "تثبيت: sudo apt install fonts-cairo   أو   brew install --cask font-cairo"
fi

STYLE="FontName=Cairo,Fontsize=${SIZE},PrimaryColour=&H00FFFFFF,OutlineColour=&H00000000,BorderStyle=1,Outline=3,Shadow=0,Alignment=2,MarginV=${MARGIN}"

# بنهرّب المسار عشان النقطتين في الفلتر
ESC_SRT="$(printf '%s' "$SRT" | sed "s/\\\\/\\\\\\\\/g; s/:/\\\\:/g; s/'/\\\\'/g")"

ffmpeg -hide_banner -y -i "$IN" \
  -vf "subtitles='${ESC_SRT}':force_style='${STYLE}'" \
  -c:v libx264 -crf 20 -preset medium -pix_fmt yuv420p \
  -c:a copy "$OUT"

echo "تم: $OUT"

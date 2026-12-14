#!/usr/bin/env bash
# يظبط صور مجلد كامل على مقاس واحد، قص من النص من غير تشويه.
# الاستخدام: bash Visuals/resize_image.sh visuals/raw visuals/ready 1080 1920
set -euo pipefail

SRC="${1:?الاستخدام: resize_image.sh <src_dir> <out_dir> <width> <height>}"
DST="${2:?الاستخدام: resize_image.sh <src_dir> <out_dir> <width> <height>}"
W="${3:-1080}"
H="${4:-1920}"

command -v ffmpeg >/dev/null || { echo "محتاج FFmpeg الأول"; exit 1; }
mkdir -p "$DST"

shopt -s nullglob
count=0
for f in "$SRC"/*.{jpg,jpeg,png,webp,JPG,PNG}; do
  base="$(basename "${f%.*}")"
  ffmpeg -hide_banner -loglevel error -y -i "$f" \
    -vf "scale=${W}:${H}:force_original_aspect_ratio=increase,crop=${W}:${H}" \
    -q:v 2 "$DST/${base}.jpg"
  count=$((count+1))
done

echo "تم تجهيز $count صورة في $DST"

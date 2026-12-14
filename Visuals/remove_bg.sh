#!/usr/bin/env bash
# يشيل خلفية صورة.
# الاستخدام: bash Visuals/remove_bg.sh visuals/raw/teacher.jpg visuals/ready/teacher.png
set -euo pipefail

IN="${1:?الاستخدام: remove_bg.sh <input_image> <output.png>}"
OUT="${2:?الاستخدام: remove_bg.sh <input_image> <output.png>}"

command -v rembg >/dev/null || { echo "محتاج rembg: pip install rembg"; exit 1; }

mkdir -p "$(dirname "$OUT")"
rembg i "$IN" "$OUT"

echo "تم: $OUT"

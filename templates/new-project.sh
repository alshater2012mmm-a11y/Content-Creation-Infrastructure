#!/usr/bin/env bash
# يفتح مشروع محتوى جديد من القوالب.
# الاستخدام: bash templates/new-project.sh اسم-المشروع [reel-60s|lesson-video|promo-30s]
set -euo pipefail

NAME="${1:?الاستخدام: new-project.sh <اسم-المشروع> [reel-60s|lesson-video|promo-30s]}"
KIND="${2:-reel-60s}"

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TPL="$HERE/${KIND}.md"
[ -f "$TPL" ] || { echo "قالب مش موجود: $KIND (المتاح: reel-60s, lesson-video, promo-30s)"; exit 1; }

PROJ="$PWD/$NAME"
[ -e "$PROJ" ] && { echo "المجلد موجود بالفعل: $PROJ"; exit 1; }

mkdir -p "$PROJ"/{script,audio,visuals/raw,visuals/ready,out}
cp "$TPL" "$PROJ/script/template.md"

cat > "$PROJ/README.md" <<MD
# $NAME

القالب المستخدم: \`$KIND\` (من \`templates/$KIND.md\`)

## المجلدات

- \`script/\` — السكريبت والتقسيم على ثواني
- \`audio/\` — التسجيل والترجمة
- \`visuals/raw\` — الصور الخام، \`visuals/ready\` — الصور بالمقاس النهائي
- \`out/\` — الفيديو النهائي (مش بيرفع على جيت هاب)

## الترتيب

اتبع \`docs/PIPELINE.md\` من الخطوة ١.
MD

echo "تم إنشاء المشروع: $PROJ"
echo "الخطوة الجاية: افتح script/template.md وابدأ من الفكرة."

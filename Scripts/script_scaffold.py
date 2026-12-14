#!/usr/bin/env python3
"""يعمل هيكل سكريبت + جدول توقيتات من موضوع ومدة.

الاستخدام:
    python Scripts/script_scaffold.py --topic "إدارة الوقت" --seconds 60 --out script/
"""
from __future__ import annotations

import argparse
import csv
from pathlib import Path

WORDS_PER_SECOND = 2.3


def build_beats(seconds: int) -> list[tuple[str, int]]:
    hook = max(3, round(seconds * 0.08))
    cta = max(5, round(seconds * 0.1))
    body = seconds - hook - cta
    point = body // 3
    beats = [("Hook — سؤال أو رقم يشد في أول ٣ ثواني", hook)]
    for i in range(1, 4):
        beats.append((f"نقطة {i} — الفكرة + مثال من الحياة اليومية", point))
    beats.append(("قفلة — جملة واحدة + طلب واحد", seconds - hook - point * 3))
    return beats


def main() -> None:
    ap = argparse.ArgumentParser(description="هيكل سكريبت لفيديوهات قصيرة")
    ap.add_argument("--topic", required=True, help="موضوع الفيديو")
    ap.add_argument("--seconds", type=int, default=60, help="مدة الفيديو بالثواني")
    ap.add_argument("--out", default="script", help="مجلد المخرجات")
    args = ap.parse_args()

    out = Path(args.out)
    out.mkdir(parents=True, exist_ok=True)

    beats = build_beats(args.seconds)
    lines = [f"# سكريبت: {args.topic}", "", f"المدة: {args.seconds} ثانية", ""]
    rows = []
    t = 0
    for name, dur in beats:
        words = int(dur * WORDS_PER_SECOND)
        lines += [f"## {name}", f"من الثانية {t} لـ {t + dur} — حوالي {words} كلمة", "", "> اكتب هنا", ""]
        rows.append({"start_s": t, "end_s": t + dur, "beat": name, "max_words": words})
        t += dur

    (out / "scaffold.md").write_text("\n".join(lines), encoding="utf-8")
    with (out / "timing.csv").open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=["start_s", "end_s", "beat", "max_words"])
        w.writeheader()
        w.writerows(rows)

    print(f"تم: {out/'scaffold.md'}")
    print(f"تم: {out/'timing.csv'}")
    print(f"حد الكلمات للسكريبت كله: {int(args.seconds * WORDS_PER_SECOND)} كلمة")


if __name__ == "__main__":
    main()

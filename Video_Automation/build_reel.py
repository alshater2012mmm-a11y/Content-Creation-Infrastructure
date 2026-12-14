#!/usr/bin/env python3
"""يبني فيديو رأسي من صور + تعليق صوتي (+ موسيقى اختيارية).

الاستخدام:
    python Video_Automation/build_reel.py \
        --images visuals/ready/*.png \
        --voice audio/voice.wav \
        --music audio/music_bed.mp3 \
        --out out/reel_with_audio.mp4

مكتوب لـ MoviePy 1.0.3.
"""
from __future__ import annotations

import argparse
from pathlib import Path

from moviepy.audio.fx.all import audio_loop
from moviepy.editor import (
    AudioFileClip,
    CompositeAudioClip,
    ImageClip,
    concatenate_videoclips,
)


def cover_clip(path: Path, duration: float, w: int, h: int) -> ImageClip:
    """يظبط الصورة تغطي المقاس بالكامل من غير تشويه (قص من النص)."""
    clip = ImageClip(str(path)).set_duration(duration)
    cw, ch = clip.size
    clip = clip.resize(max(w / cw, h / ch))
    return clip.crop(x_center=clip.w / 2, y_center=clip.h / 2, width=w, height=h)


def main() -> None:
    ap = argparse.ArgumentParser(description="بناء فيديو رأسي من صور وصوت")
    ap.add_argument("--images", nargs="+", required=True, help="مسارات الصور بالترتيب")
    ap.add_argument("--voice", required=True, help="ملف التعليق الصوتي")
    ap.add_argument("--music", help="موسيقى خلفية (اختياري)")
    ap.add_argument("--out", default="out/reel_with_audio.mp4", help="ملف المخرَج")
    ap.add_argument("--width", type=int, default=1080)
    ap.add_argument("--height", type=int, default=1920)
    ap.add_argument("--fps", type=int, default=30)
    ap.add_argument("--music-level", type=float, default=0.12, help="مستوى الموسيقى (0.12 هادية)")
    args = ap.parse_args()

    images = [Path(p) for p in args.images]
    missing = [str(p) for p in images if not p.is_file()]
    if missing:
        raise SystemExit("صور مش موجودة:\n" + "\n".join(missing))
    if not Path(args.voice).is_file():
        raise SystemExit(f"ملف الصوت مش موجود: {args.voice}")

    voice = AudioFileClip(args.voice)
    total = voice.duration
    per = total / len(images)

    clips = [cover_clip(p, per, args.width, args.height) for p in images]
    video = concatenate_videoclips(clips, method="compose")

    tracks = [voice]
    if args.music:
        music = audio_loop(AudioFileClip(args.music), duration=total).volumex(args.music_level)
        tracks.append(music)
    video = video.set_audio(CompositeAudioClip(tracks))

    out = Path(args.out)
    out.parent.mkdir(parents=True, exist_ok=True)
    video.write_videofile(
        str(out),
        fps=args.fps,
        codec="libx264",
        audio_codec="aac",
        preset="medium",
        threads=4,
    )
    print(f"تم: {out}  ({total:.1f} ثانية، {len(images)} صورة)")
    print("الخطوة الجاية: bash Video_Automation/burn_subtitles.sh " f"{out} audio/voice.srt out/reel_final.mp4")


if __name__ == "__main__":
    main()

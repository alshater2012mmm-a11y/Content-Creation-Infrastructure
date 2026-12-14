# Video_Automation — المونتاج بالكود

| الملف | بيعمل إيه | الأداة |
|---|---|---|
| `build_reel.py` | يبني فيديو رأسي من صور + صوت (+ موسيقى اختيارية) | MoviePy (MIT) |
| `burn_subtitles.sh` | يحرق الترجمة العربية جوه الفيديو بخط Cairo | FFmpeg + libass |
| `mux_audio.sh` | يخلط موسيقى أو تعليق تاني على فيديو جاهز | FFmpeg |

## الترتيب

```
صور + صوت  →  build_reel.py  →  burn_subtitles.sh  →  mux_audio.sh (اختياري)  →  الفيديو النهائي
```

الترجمة بتتحرق **بعد** المونتاج، عشان التوقيتات تتظبط على الصوت النهائي مش على المسودة.

## ملاحظات تقنية

- `build_reel.py` مكتوب لـ **MoviePy 1.0.3** (`pip install "moviepy==1.0.3"`). إصدار ٢ غيّر واجهة البرمجة.
- `burn_subtitles.sh` بيعتمد على libass اللي جوه FFmpeg، وده بيتعامل مع تشابك الحروف العربية واتجاهها لوحده.
- لو الخط مش متثبت على الجهاز، الترجمة هتطلع بخط افتراضي مش حلو. تثبيت Cairo:

```bash
# Linux
sudo apt install fonts-cairo
# macOS
brew install --cask font-cairo
```

- أي مخرج بيتحفظ في `out/` وده متجاهَل في `.gitignore` — مش بيرفع مع الكود.

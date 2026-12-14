# كتالوج الأدوات المجانية مفتوحة المصدر

كل أداة هنا مجانية ومفتوحة المصدر، والرخصة مكتوبة جنبها. راجعنا الرخصة من صفحة المستودع الرسمية على GitHub (تاريخ المراجعة: ديسمبر ٢٠٢٦).
لو أداة رخصتها مش من عائلة MIT / Apache-2.0 / GPL، مكتوب ده صريح، ومفيش أداة مدفوعة في الكتالوج خالص.

---

## ١) توليد الأفكار وكتابة السكريبت

| الأداة | الرخصة | بيعمل إيه | إزاي بنستخدمه |
|---|---|---|---|
| **Ollama** — [github.com/ollama/ollama](https://github.com/ollama/ollama) | MIT | بيشغّل موديلات لغوية على الجهاز نفسه، من غير إنترنت ومن غير فلوس | بنشغّله بالموديل، وبنبعتله قوالب الأفكار والسكريبت اللي في `Scripts/prompts/` |
| **llama.cpp** — [github.com/ggml-org/llama.cpp](https://github.com/ggml-org/llama.cpp) | MIT | تشغيل الموديلات المحلية بسرعة على CPU | بديل لـ Ollama لو الجهاز ضعيف أو عايزين تحكم أكتر |
| **Qwen3** — [huggingface.co/Qwen](https://huggingface.co/Qwen) | Apache-2.0 | موديل عربي/إنجليزي كويس، بيشتغل من غير GPU قوي | الموديل المقترح مع Ollama: `ollama run qwen3:8b` |

```bash
# تثبيت وتشغيل
curl -fsSL https://ollama.com/install.sh | sh
ollama run qwen3:8b
```

---

## ٢) تحويل النص لصوت (TTS)

| الأداة | الرخصة | بيعمل إيه | إزاي بنستخدمه |
|---|---|---|---|
| **Piper** — [github.com/rhasspy/piper](https://github.com/rhasspy/piper) | MIT | TTS محلي سريع وخفيف، بأصوات عربية | `Audio/tts_piper.sh` بيحوّل ملف نص لـ WAV |
| **Coqui TTS** — [github.com/coqui-ai/TTS](https://github.com/coqui-ai/TTS) | MPL-2.0 (مفتوحة المصدر) | أصوات أكتر وتنوع في النبرة | بديل لو صوت Piper مش عاجبنا |
| **eSpeak NG** — [github.com/espeak-ng/espeak-ng](https://github.com/espeak-ng/espeak-ng) | GPL-3.0 | TTS خفيف جداً بيشتغل على أي جهاز | احتياطي أخير بس، صوته آلي |

```bash
pip install piper-tts
# نزّل صوت عربي من مستودع الأصوات: https://huggingface.co/rhasspy/piper-voices
```

> ملاحظة مهمة: أفضل صوت في شغلنا هو **تسجيل الدكتور بنفسه**. الـTTS للبروفة أو للمسودات، ولما الدكتور يسجّل بنستخدم تسجيله هو.

---

## ٣) تفريغ الصوت لنص وترجمة (Whisper)

| الأداة | الرخصة | بيعمل إيه | إزاي بنستخدمه |
|---|---|---|---|
| **openai/whisper** — [github.com/openai/whisper](https://github.com/openai/whisper) | MIT | تفريغ صوت عربي + ملف SRT بالتوقيتات | `Audio/transcribe_whisper.sh` |
| **faster-whisper** — [github.com/SYSTRAN/faster-whisper](https://github.com/SYSTRAN/faster-whisper) | MIT | نفس الدقة بسرعة أعلى وذاكرة أقل | البديل الافتراضي لو الجهاز بطيء |
| **whisper.cpp** — [github.com/ggml-org/whisper.cpp](https://github.com/ggml-org/whisper.cpp) | MIT | نسخة C++ تشتغل من غير Python | على أجهزة ضعيفة أو تشغيل مضمّن |
| **WhisperX** — [github.com/m-bain/whisperX](https://github.com/m-bain/whisperX) | BSD-2-Clause (مفتوحة المصدر) | توقيتات على مستوى الكلمة | لما نحتاج ترجمة تظهر كلمة كلمة |
| **stable-ts** — [github.com/jianfch/stable-ts](https://github.com/jianfch/stable-ts) | MIT | تثبيت التوقيتات وتقليل التقطيع | لو الترجمة بتظهر متأخرة أو سريعة |

```bash
pip install openai-whisper        # أو: pip install faster-whisper
```

---

## ٤) توليد الصور وإزالة الخلفيات

| الأداة | الرخصة | بيعمل إيه | إزاي بنستخدمه |
|---|---|---|---|
| **Stable Diffusion WebUI** — [github.com/AUTOMATIC1111/stable-diffusion-webui](https://github.com/AUTOMATIC1111/stable-diffusion-webui) | AGPL-3.0 | توليد صور محلي بواجهة سهلة | صور خلفيات ومشاهد للفيديوهات |
| **ComfyUI** — [github.com/Comfy-Org/ComfyUI](https://github.com/Comfy-Org/ComfyUI) | GPL-3.0 | توليد صور بخطوات مرتّبة (workflow) | لما نحتاج تحكم دقيق في الصورة |
| **diffusers** — [github.com/huggingface/diffusers](https://github.com/huggingface/diffusers) | Apache-2.0 | مكتبة Python لتوليد الصور بالكود | بنستخدمها جوه سكربتاتنا مباشرة |
| **FLUX.1 [schnell]** — [github.com/black-forest-labs/flux](https://github.com/black-forest-labs/flux) | Apache-2.0 (نسخة `schnell` بس؛ `dev` غير تجاري) | موديل صور سريع وجودة عالية | لما الجهاز يقدر يشغّل موديل أكبر |
| **rembg** — [github.com/danielgatis/rembg](https://github.com/danielgatis/rembg) | MIT | إزالة خلفية الصور | `Visuals/remove_bg.sh` |
| **backgroundremover** — [github.com/nadermx/backgroundremover](https://github.com/nadermx/backgroundremover) | MIT | إزالة خلفية صور **وفيديو** | لو محتاجين نفصل شخص عن خلفيته في مقطع |
| **Pillow** — [github.com/python-pillow/Pillow](https://github.com/python-pillow/Pillow) | MIT-CMU (HPND) | قص وتكبير وكتابة نص على الصور بالكود | مع `arabic-reshaper` + `python-bidi` لكتابة عربي مظبوط |
| **arabic-reshaper** — [github.com/mpcabd/python-arabic-reshaper](https://github.com/mpcabd/python-arabic-reshaper) | MIT | يوصّل الحروف العربية ببعضها صح | إجباري مع Pillow لو بنكتب عربي |
| **python-bidi** — [github.com/MeirKriheli/python-bidi](https://github.com/MeirKriheli/python-bidi) | LGPL-3.0 | يظبط اتجاه النص العربي من اليمين للشمال | مع reshaper دايماً |
| **ImageMagick** — [github.com/ImageMagick/ImageMagick](https://github.com/ImageMagick/ImageMagick) | ImageMagick License (متوافقة مع Apache-2.0) | تحويل وضغط ودفعات صور من التيرمنال | تجهيز صور كتير مرة واحدة |
| **OpenCV** — [github.com/opencv/opencv](https://github.com/opencv/opencv) | Apache-2.0 | معالجة صور وفيديو بالكود | كشف وتتبع وتعديل مشاهد |

```bash
pip install rembg pillow arabic-reshaper python-bidi opencv-python
```

---

## ٥) المونتاج البرمجي والترجمة المدمجة

| الأداة | الرخصة | بيعمل إيه | إزاي بنستخدمه |
|---|---|---|---|
| **FFmpeg** — [ffmpeg.org](https://ffmpeg.org/) | LGPL-2.1+ (أو GPL-2.0 لو البناء بـ `--enable-gpl`) | العمود الفقري: قص، دمج، حرق ترجمة، خلط صوت، تحويل صيغ | كل سكربتات `Video_Automation/` بتستخدمه |
| **MoviePy** — [github.com/Zulko/moviepy](https://github.com/Zulko/moviepy) | MIT | مونتاج بالكود: صور + صوت + مؤثرات | `Video_Automation/build_reel.py` |
| **libass** (جوه FFmpeg) | ISC | بيرسم الترجمة العربية صح (تشابك واتجاه) | فلتر `subtitles` في FFmpeg |
| **NumPy** — [github.com/numpy/numpy](https://github.com/numpy/numpy) | BSD-3-Clause | حسابات الصوت والصورة | مع MoviePy/librosa |
| **pydub** — [github.com/jiaaro/pydub](https://github.com/jiaaro/pydub) | MIT | قص ودمج الصوت بسهولة | تقطيع الصوت على السكريبت |
| **librosa** — [github.com/librosa/librosa](https://github.com/librosa/librosa) | ISC | تحليل الصوت والموسيقى (إيقاع، مستوى) | ضبط الموسيقى تحت الكلام |
| **yt-dlp** — [github.com/yt-dlp/yt-dlp](https://github.com/yt-dlp/yt-dlp) | Unlicense (ملك عام) | تنزيل مراجع وصور ومقاطع | مراجع بصرية للمونتاج |

```bash
# FFmpeg
sudo apt install ffmpeg          # أو: brew install ffmpeg
# Python
pip install "moviepy==1.0.3" numpy pydub librosa yt-dlp
```

---

## ٦) خطوط عربية مفتوحة

| الخط | الرخصة | بنستخدمه في |
|---|---|---|
| **Cairo** | SIL OFL 1.1 | الترجمة المدمجة والعناوين (افتراضي في سكربتاتنا) |
| **Amiri** | SIL OFL 1.1 | النصوص الطويلة والاقتباسات |
| **Tajawal** | SIL OFL 1.1 | عناوين الريلز |

كلها من [github.com/google/fonts](https://github.com/google/fonts).

---

## ٧) أدوات بنستخدمها فعلاً في الشغل

| الأداة | الرخصة | ملاحظة |
|---|---|---|
| **MoneyPrinterTurbo** — [github.com/harry0703/MoneyPrinterTurbo](https://github.com/harry0703/MoneyPrinterTurbo) | MIT | بيبني فيديو من مشاهد حقيقية + صوت + ترجمة. مش بيعمل شخصيات متحركة، فبنستخدمه للمشاهد الواقعية بس |
| **reel-studio-ar** — [github.com/abdelmaseh/reel-studio-ar](https://github.com/abdelmaseh/reel-studio-ar) | غير محددة في المستودع | نظام ريلز عربي بنستخدمه كمرجع للترتيب والستايل. رخصته مش واضحة، فمفيش كود منه هنا |

---

## أدوات مجانية لكن مش مفتوحة المصدر (بره المستودع)

دي أدوات بنستخدمها على المتصفح بحساب الدكتور، مجانية بحدود يومية، ومش جزء من المستودع لأن كودها مش مفتوح:

- **Google Flow** و**Gemini** (صور) — مجاني بحدود يومية.
- **Mixkit** و**Pexels** — مقاطع وصور مجانية الترخيص، بس مش مفتوحة المصدر.
- **Remotion** — رخصة Remotion (مجاني للأفراد)، مش من عائلة MIT/Apache/GPL، فمش بنعتمد عليه في السكربتات الأساسية.

القاعدة: لو أداة من دول بقى ليها بديل مفتوح المصدر بيعمل نفس الشغل، بنستخدم البديل.

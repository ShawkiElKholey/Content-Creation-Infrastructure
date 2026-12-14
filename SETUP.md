# التنصيب (مرة واحدة بس)

الخطوات دي على ويندوز. لو على لينكس أو ماك، الأوامر مكتوبة بين قوسين.

## 1. البرامج الأساسية

- **Python 3.11 أو أحدث** — من <https://www.python.org/downloads/>. على ويندوز علّم على `Add Python to PATH` قبل التنصيب.
- **FFmpeg** — `winget install Gyan.FFmpeg` (لينكس: `sudo apt install ffmpeg`، ماك: `brew install ffmpeg`).
- **ImageMagick** — `winget install ImageMagick.ImageMagick` (لينكس: `sudo apt install imagemagick`).
- **خط عربي** — نزّل Amiri أو Cairo من <https://fonts.google.com> واضغط على الخط ثم Install.

اتأكد إن كل حاجة شغالة:

```bash
bash templates/check_setup.sh
```

## 2. Ollama (أفكار وكتابة)

1. نزّل من <https://ollama.com/download> وثبّته.
2. نزّل موديل شغال بالعربي:

```bash
ollama pull qwen2.5:7b
```

3. جرّب:

```bash
ollama run qwen2.5:7b "اكتبلي 10 أفكار فيديو قصير عن قصة سيدنا يوسف"
```

> لو اللابتوب ذاكرته قليلة، استخدم `qwen2.5:3b` بدل `7b`.

## 3. Piper (تحويل النص لصوت)

```bash
pip install piper-tts
python3 -m piper_tts.download_voices ar_JO-kareem-medium
```

الصوت العربي المتاح حاليًا اسمه `ar_JO-kareem` (نسختين: `low` و`medium`).

## 4. Whisper (كلام ← نص وترجمة)

```bash
pip install -U openai-whisper
```

ولو عايز أسرع على نفس الجهاز:

```bash
pip install faster-whisper
```

## 5. rembg (إزالة الخلفية)

```bash
pip install "rembg[cpu,cli]"
```

> أول مرة تشغّل rembg هينزّل موديل لوحده (تقريبًا 170 ميجا).

## 6. MoviePy (مونتاج بالكود)

```bash
pip install moviepy
```

## 7. ComfyUI (توليد صور) — اختياري

```bash
git clone https://github.com/Comfy-Org/ComfyUI
cd ComfyUI
pip install -r requirements.txt
python main.py
```

بعدها افتح <http://127.0.0.1:8188> في المتصفح.

## 8. Demucs (فصل الموسيقى عن الكلام) — اختياري

```bash
pip install -U demucs
```

## ملاحظات تنصيب

- لو `python3` مش موجود على ويندوز، استخدم `python` بدل `python3` في الأوامر.
- لو `pip` بيقول `command not found`، استخدم `python -m pip`.
- مفيش أي مفاتيح API في الخطوات دي. كل حاجة بتشتغل على جهازك.

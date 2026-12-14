# المرحلة 2: الصوت (تعليق صوتي، تنظيف، تحويل لكلام)

## الأدوات

| الأداة | الرخصة | بتعمل إيه |
|---|---|---|
| [Piper](https://github.com/OHF-Voice/piper1-gpl) | GPL-3.0 | تحويل النص لصوت محلي، فيه صوت عربي |
| [Whisper](https://github.com/openai/whisper) | MIT | كلام ← نص + ملف ترجمة `srt` |
| [faster-whisper](https://github.com/SYSTRAN/faster-whisper) | MIT | نفس Whisper لكن أسرع |
| [whisper.cpp](https://github.com/ggml-org/whisper.cpp) | MIT | Whisper بدون Python (لأجهزة ضعيفة) |
| [Demucs](https://github.com/adefossez/demucs) | MIT | فصل الموسيقى عن الكلام |
| [FFmpeg](https://github.com/FFmpeg/FFmpeg) | LGPL/GPL | تنظيف وتوحيد مستوى الصوت |

> ملاحظة: مستودع `rhasspy/piper` القديم اتقفل (archived). النسخة الشغالة والمحدثة هي `OHF-Voice/piper1-gpl` اللي فوق.

## السكربتات الجاهزة

### 1. تعليق صوتي من نص

```bash
bash Audio/tts_piper.sh script.txt voice.wav
# أو بصوت مختلف
bash Audio/tts_piper.sh script.txt voice.wav ar_JO-kareem-low
```

نزّل الصوت العربي مرة واحدة:

```bash
python3 -m piper_tts.download_voices ar_JO-kareem-medium
```

### 2. تنظيف الصوت

```bash
bash Audio/clean_voice.sh raw.wav clean.wav
```

بيعمل: قطع الترددات المنخفضة، إزالة ضوضاء، ضغط خفيف، وتوحيد المستوى على -16 LUFS (مستوى مناسب للفيديو والمنصات).

### 3. تحويل الكلام لنص وترجمة

```bash
bash Audio/transcribe.sh voice.wav
# موديل أكبر لدقة أعلى
bash Audio/transcribe.sh voice.wav medium
```

بيطلع ملف `voice.srt` جنب الملف الأصلي.

## نصائح تسجيل

- سجّل في أوضة فيها سجاد وستائر، وبلاش أوضة فاضية.
- الميكروفون قريب من بقك (شبر تقريبًا) وبعيد عن الكمبيوتر.
- سجّل 48 كيلوهرتز، مونو، ولو فيه ضوضاء خفيفة السكربت بيشيلها.
- سيب نص ثانية سكوت في الأول والآخر.

## لو عايز أسرع ترانسكريبت

```bash
pip install faster-whisper
python -c "from faster_whisper import WhisperModel as W; m=W('small',compute_type='int8'); s,_=m.transcribe('voice.wav',language='ar'); print('\n'.join(x.text for x in s))"
```

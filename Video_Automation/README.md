# المرحلة 4: تركيب الفيديو

## الأدوات

| الأداة | الرخصة | بتعمل إيه |
|---|---|---|
| [FFmpeg](https://github.com/FFmpeg/FFmpeg) | LGPL/GPL | المحرك الأساسي للتركيب والترجمة والتصدير |
| [MoviePy](https://github.com/Zulko/moviepy) | MIT | مونتاج بالكود بلغة Python |
| [Subtitle Edit](https://github.com/SubtitleEdit/subtitleedit) | MIT | تعديل ملف الترجمة باليد |
| [Kdenlive](https://github.com/KDE/kdenlive) | GPL-3.0 | مونتاج كامل بواجهة |
| [OBS Studio](https://github.com/obsproject/obs-studio) | GPL-2.0 | تسجيل الشاشة للكورسات |

## شكل مجلد المشروع

السكربتات بتشتغل على الشكل ده بالظبط (سكربت `templates/new-project.sh` بيعمله لك أوتوماتيك):

```
projects/my-video/
├── images/           الصور بالترتيب (001.jpg, 002.jpg, ...)
├── audio/
│   ├── voice.wav     التعليق الصوتي (إلزامي)
│   └── music.mp3     موسيقى خلفية (اختياري)
├── subtitles.srt     الترجمة (اختياري)
└── output/           الفيديو النهائي هنا
```

## السكربتات الجاهزة

### 1. تركيب فيديو رأسي من الصور + الصوت

```bash
bash Video_Automation/build_vertical_video.sh projects/my-video
```

بيعمل إيه:
- يوزّع الصور بالتساوي على مدة الصوت.
- يكبّر كل صورة ويقصّها على 1080×1920 من غير تشويه.
- يخلط الموسيقى الخلفية على مستوى منخفض (لو موجودة).
- يصدّر MP4 بترميز H.264 مناسب للمنصات.
- لو فيه `subtitles.srt` يحرق الترجمة على الفيديو.

مقاس مختلف (أفقي مثلاً):

```bash
SIZE=1920x1080 bash Video_Automation/build_vertical_video.sh projects/my-video
```

### 2. حرق الترجمة على فيديو جاهز

```bash
bash Video_Automation/burn_subtitles.sh input.mp4 subtitles.srt output.mp4
```

الخط الافتراضي Amiri. غيّره لو مش مثبت:

```bash
FONT=Cairo bash Video_Automation/burn_subtitles.sh input.mp4 subtitles.srt output.mp4
```

## ملاحظات على الترجمة

- الخط لازم يكون مثبت على الجهاز. لو مش موجود، النظام بيستخدم أقرب خط عربي متاح.
- مكان الترجمة بيتظبط من `MarginV` جوه السكربت (رقم أكبر = أعلى). القيمة الحالية 25 بتخليها قريبة من تحت.
- لو الترجمة طلعت مقطوعة أو الحروف مش متوصلة، غيّر الخط: `FONT=Cairo bash Video_Automation/burn_subtitles.sh ...`

## إعدادات التصدير المستخدمة

| الإعداد | القيمة | ليه |
|---|---|---|
| الكوديك | H.264 (libx264) | بيشتغل على كل المنصات |
| الجودة | CRF 20 | توازن بين الحجم والوضوح |
| الصوت | AAC 192k | مناسب للمنصات |
| المستوى | -16 LUFS | مستوى الصوت اللي المنصات بتستعمله |
| الإطارات | 30 fps | كافي لريلز وشورتس |

## مونتاج بالكود بـ MoviePy (لو عايز تحكم أكتر)

```python
from moviepy import ImageClip, AudioFileClip, concatenate_videoclips

voice = AudioFileClip("projects/my-video/audio/voice.wav")
clips = [ImageClip(p).with_duration(voice.duration / 3) for p in
         ["projects/my-video/images/001.jpg",
          "projects/my-video/images/002.jpg",
          "projects/my-video/images/003.jpg"]]
video = concatenate_videoclips(clips).with_audio(voice).resized((1080, 1920))
video.write_videofile("projects/my-video/output/video.mp4", fps=30)
```

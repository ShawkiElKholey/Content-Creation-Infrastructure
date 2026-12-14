# المرحلة 3: الصور

## الأدوات

| الأداة | الرخصة | بتعمل إيه |
|---|---|---|
| [ComfyUI](https://github.com/Comfy-Org/ComfyUI) | GPL-3.0 | توليد صور بالذكاء الاصطناعي على جهازك |
| [rembg](https://github.com/danielgatis/rembg) | MIT | إزالة خلفية الصور (صورة أو مجلد) |
| [ImageMagick](https://github.com/ImageMagick/ImageMagick) | ImageMagick License | قص، تحجيم، ضغط، تصدير |
| [Upscayl](https://github.com/upscayl/upscayl) | AGPL-3.0 | تكبير الصور بجودة أعلى (برنامج بواجهة) |

## السكربتات الجاهزة

### 1. إزالة الخلفية لمجلد كامل

```bash
bash Visuals/remove_background.sh images_raw/ images_clean/
```

### 2. تصدير بأحجام المنصات

```bash
# فيديو رأسي (ريلز/تيك توك/شورتس)
bash Visuals/resize_export.sh image.jpg export 1080x1920

# صورة مربعة لإنستجرام
bash Visuals/resize_export.sh image.jpg export 1080x1080

# غلاف يوتيوب
bash Visuals/resize_export.sh image.jpg export 1280x720
```

بيشتغل على صورة واحدة أو على مجلد كامل.

## مقاسات مهمة

| المكان | المقاس |
|---|---|
| ريلز / تيك توك / شورتس | 1080×1920 |
| منشور إنستجرام / فيسبوك | 1080×1080 |
| غلاف يوتيوب | 1280×720 |
| صورة داخل فيديو أفقي | 1920×1080 |

## توليد الصور بـ ComfyUI

1. شغّل `python main.py` من مجلد ComfyUI.
2. افتح <http://127.0.0.1:8188>.
3. ابدأ من قالب جاهز (Workflow ← Browse Templates) واكتب الوصف (Prompt) بالإنجليزي.
4. لو عايز صورة بنفس ستايل كل فيديوهاتك، احفظ الـ workflow باسم المشروع واستخدمه كل مرة.

## ملاحظة عن الكتابة العربية على الصور

ImageMagick بيرسم نص عربي صح لو الجهاز فيه `libraqm` + خط عربي مثبّت. لو النص طلع مقلوب أو الحروف مقطوعة، اكتب النص العربي في أداة تصميم (أو على الشاشة في الفيديو نفسه) بدل ImageMagick.

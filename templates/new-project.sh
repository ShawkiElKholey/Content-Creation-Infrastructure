#!/usr/bin/env bash
# إنشاء مشروع جديد جاهز للشغل
# الاستخدام: bash templates/new-project.sh my-video
set -euo pipefail

NAME="${1:-}"
if [ -z "$NAME" ]; then
  echo "الاستخدام: bash templates/new-project.sh my-video"
  exit 1
fi

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DIR="$ROOT/projects/$NAME"

if [ -d "$DIR" ]; then
  echo "المشروع موجود بالفعل: $DIR"
  exit 1
fi

mkdir -p "$DIR"/images "$DIR"/audio "$DIR"/output

cat > "$DIR/project.md" <<MD
# المشروع: $NAME

- **النوع:** (قصة قرآنية / درس كورس / ريلز)
- **المنصة:**
- **المدة المستهدفة:**
- **تاريخ النشر المطلوب:**

## الفكرة

## السكربت

(اكتب هنا أو حط ملف السكربت جنب الملف ده)

## الصور

حط الصور في \`images/\` بالترتيب: \`001.jpg\`, \`002.jpg\`, \`003.jpg\` ...

## الصوت

- \`audio/voice.wav\` — التعليق الصوتي (إلزامي)
- \`audio/music.mp3\` — موسيقى خلفية (اختياري)

## الترجمة

\`subtitles.srt\` في جذر المشروع (اختياري، بيتحرق على الفيديو لو موجود).

## خطوات التنفيذ

\`\`\`bash
# 1. تعليق صوتي من نص
bash Audio/tts_piper.sh $NAME.txt projects/$NAME/audio/raw.wav

# 2. تنظيف الصوت
bash Audio/clean_voice.sh projects/$NAME/audio/raw.wav projects/$NAME/audio/voice.wav

# 3. ترجمة من الصوت
bash Audio/transcribe.sh projects/$NAME/audio/voice.wav
mv projects/$NAME/audio/voice.srt projects/$NAME/subtitles.srt

# 4. تركيب الفيديو
bash Video_Automation/build_vertical_video.sh projects/$NAME
\`\`\`

## ملاحظات

MD

cat > "$DIR/.gitkeep" <<'K'
K
for d in images audio output; do : > "$DIR/$d/.gitkeep"; done

echo "تم إنشاء المشروع: $DIR"
echo "الخطوة الجاية: حط الصور في images/ والتعليق الصوتي في audio/voice.wav"

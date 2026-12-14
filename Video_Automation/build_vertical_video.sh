#!/usr/bin/env bash
# تركيب فيديو من صور + تعليق صوتي (+ موسيقى وترجمة اختيارية)
# الاستخدام: bash Video_Automation/build_vertical_video.sh projects/my-video
#   متغيرات اختيارية: SIZE=1080x1920  CRF=20  FONT=Amiri
set -euo pipefail

PROJECT="${1:-}"
if [ -z "$PROJECT" ]; then
  echo "الاستخدام: bash Video_Automation/build_vertical_video.sh projects/my-video"
  exit 1
fi
if [ ! -d "$PROJECT" ]; then
  echo "مش لاقي مجلد المشروع: $PROJECT"
  exit 1
fi
PROJECT="$(cd "$PROJECT" && pwd)"

IMG_DIR="$PROJECT/images"
VOICE="$PROJECT/audio/voice.wav"
OUT_DIR="$PROJECT/output"
SIZE="${SIZE:-1080x1920}"
CRF="${CRF:-20}"
FONT="${FONT:-Amiri}"
W="${SIZE%x*}"
H="${SIZE#*x}"

if [ ! -f "$VOICE" ]; then
  echo "مش لاقي التعليق الصوتي: $VOICE"
  exit 1
fi
if [ ! -d "$IMG_DIR" ]; then
  echo "مش لاقي مجلد الصور: $IMG_DIR"
  exit 1
fi

mapfile -t IMAGES < <(find "$IMG_DIR" -maxdepth 1 -type f \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' \) | sort)
COUNT=${#IMAGES[@]}
if [ "$COUNT" -eq 0 ]; then
  echo "مفيش صور في $IMG_DIR"
  exit 1
fi

mkdir -p "$OUT_DIR"
OUT="$OUT_DIR/video.mp4"

DUR=$(ffprobe -v error -show_entries format=duration -of default=nw=1:nk=1 "$VOICE")
if [ -z "$DUR" ]; then
  echo "مش قادر أقرأ مدة الصوت"
  exit 1
fi

PER=$(awk -v d="$DUR" -v n="$COUNT" 'BEGIN{printf "%.4f", d/n}')
echo "المدة: ${DUR}ث | الصور: ${COUNT} | مدة كل صورة: ${PER}ث | المقاس: ${SIZE}"

LIST=$(mktemp)
for f in "${IMAGES[@]}"; do
  printf "file '%s'\nduration %s\n" "$f" "$PER" >> "$LIST"
done
printf "file '%s'\n" "${IMAGES[${#IMAGES[@]}-1]}" >> "$LIST"

MUSIC=""
for m in "$PROJECT/audio/music.mp3" "$PROJECT/audio/music.m4a" "$PROJECT/audio/music.wav"; do
  if [ -f "$m" ]; then MUSIC="$m"; break; fi
done

# الترجمة: بنشتغل من جوه مجلد المشروع باسم نسبي، عشان مسارات ويندوز ما تبوظش الفلتر
SUB_FILTER=""
if [ -f "$PROJECT/subtitles.srt" ]; then
  SUB_FILTER=",subtitles=subtitles.srt:force_style='FontName=${FONT},Fontsize=18,PrimaryColour=&H00FFFFFF,OutlineColour=&H00000000,BorderStyle=1,Outline=2,Shadow=0,MarginV=25,Alignment=2'"
  echo "هيتم حرق الترجمة من: subtitles.srt"
fi

VF="scale=${W}:${H}:force_original_aspect_ratio=increase,crop=${W}:${H},setsar=1,fps=30,format=yuv420p${SUB_FILTER}"

cd "$PROJECT"

if [ -n "$MUSIC" ]; then
  echo "موسيقى خلفية: $(basename "$MUSIC")"
  ffmpeg -y -hide_banner -loglevel warning \
    -f concat -safe 0 -i "$LIST" \
    -i "$VOICE" \
    -stream_loop -1 -i "$MUSIC" \
    -filter_complex "[0:v]${VF}[v];[1:a]loudnorm=I=-16:TP=-1.5:LRA=11[a1];[2:a]volume=0.10[a2];[a1][a2]amix=inputs=2:duration=first:dropout_transition=0[a]" \
    -map "[v]" -map "[a]" -t "$DUR" \
    -c:v libx264 -preset veryfast -crf "$CRF" -pix_fmt yuv420p \
    -c:a aac -b:a 192k -movflags +faststart \
    "$OUT"
else
  ffmpeg -y -hide_banner -loglevel warning \
    -f concat -safe 0 -i "$LIST" \
    -i "$VOICE" \
    -filter_complex "[0:v]${VF}[v];[1:a]loudnorm=I=-16:TP=-1.5:LRA=11[a]" \
    -map "[v]" -map "[a]" -t "$DUR" \
    -c:v libx264 -preset veryfast -crf "$CRF" -pix_fmt yuv420p \
    -c:a aac -b:a 192k -movflags +faststart \
    "$OUT"
fi

rm -f "$LIST"
echo "تم: $OUT"

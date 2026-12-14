#!/usr/bin/env bash
# حرق الترجمة على فيديو جاهز بخط عربي واضح
# الاستخدام: bash Video_Automation/burn_subtitles.sh input.mp4 subtitles.srt output.mp4
#   متغير اختياري: FONT=Cairo (الافتراضي Amiri)
set -euo pipefail

IN="${1:-}"
SRT="${2:-}"
OUT="${3:-}"

if [ -z "$IN" ] || [ -z "$SRT" ] || [ -z "$OUT" ]; then
  echo "الاستخدام: bash Video_Automation/burn_subtitles.sh input.mp4 subtitles.srt output.mp4"
  exit 1
fi
for f in "$IN" "$SRT"; do
  if [ ! -f "$f" ]; then echo "مش لاقي الملف: $f"; exit 1; fi
done

FONT="${FONT:-Amiri}"
mkdir -p "$(dirname "$OUT")"

ffmpeg -y -hide_banner -loglevel warning -i "$IN" \
  -vf "subtitles=filename='$(printf '%s' "$SRT" | sed "s/'/'\\\\''/g")':force_style='FontName=${FONT},Fontsize=18,PrimaryColour=&H00FFFFFF,OutlineColour=&H00000000,BorderStyle=1,Outline=2,Shadow=0,MarginV=25,Alignment=2'" \
  -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p \
  -c:a copy -movflags +faststart "$OUT"

echo "تم: $OUT"

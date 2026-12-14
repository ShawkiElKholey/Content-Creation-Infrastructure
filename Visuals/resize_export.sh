#!/usr/bin/env bash
# تصدير صورة أو مجلد كامل بمقاس محدد (بدون تشويه: بيغطي المقاس ويقص الزيادة)
# الاستخدام: bash Visuals/resize_export.sh <ملف أو مجلد> [مجلد الخروج] [المقاس]
#   أمثلة المقاسات: 1080x1920  1080x1080  1280x720  1920x1080
set -euo pipefail

IN="${1:-}"
OUT_DIR="${2:-export}"
SIZE="${3:-1080x1920}"

if [ -z "$IN" ]; then
  echo "الاستخدام: bash Visuals/resize_export.sh <ملف أو مجلد> [مجلد الخروج] [المقاس]"
  exit 1
fi

# ImageMagick 7 اسمه magick، و6 اسمه convert
if command -v magick >/dev/null 2>&1; then
  IM=magick
elif command -v convert >/dev/null 2>&1; then
  IM=convert
else
  echo "ImageMagick مش مثبت. نصّبه الأول (شوف SETUP.md)"
  exit 1
fi

mkdir -p "$OUT_DIR"

process_one() {
  local f="$1"
  local base name
  base="$(basename "$f")"
  name="${base%.*}"
  "$IM" "$f" -auto-orient -resize "${SIZE}^" -gravity center -extent "$SIZE" \
    -strip -quality 88 "$OUT_DIR/${name}_${SIZE}.jpg"
  echo "تم: $OUT_DIR/${name}_${SIZE}.jpg"
}

if [ -d "$IN" ]; then
  shopt -s nullglob nocaseglob
  for f in "$IN"/*.jpg "$IN"/*.jpeg "$IN"/*.png "$IN"/*.webp; do
    process_one "$f"
  done
  shopt -u nullglob nocaseglob
else
  process_one "$IN"
fi

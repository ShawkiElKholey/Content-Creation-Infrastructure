#!/usr/bin/env bash
# إزالة خلفية الصور باستخدام rembg (بدون إنترنت بعد أول تنزيل للموديل)
# الاستخدام: bash Visuals/remove_background.sh images_raw/ images_clean/
set -euo pipefail

IN_DIR="${1:-}"
OUT_DIR="${2:-}"

if [ -z "$IN_DIR" ] || [ -z "$OUT_DIR" ]; then
  echo "الاستخدام: bash Visuals/remove_background.sh images_raw/ images_clean/"
  exit 1
fi
if [ ! -d "$IN_DIR" ]; then
  echo "مش لاقي المجلد: $IN_DIR"
  exit 1
fi

mkdir -p "$OUT_DIR"

# rembg p = معالجة مجلد كامل
rembg p "$IN_DIR" "$OUT_DIR"

echo "الصور النظيفة في: $OUT_DIR"

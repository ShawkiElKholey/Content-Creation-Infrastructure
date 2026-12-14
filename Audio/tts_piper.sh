#!/usr/bin/env bash
# تحويل ملف نصي إلى تعليق صوتي بصوت محلي (Piper) - مجاني وبدون إنترنت
# الاستخدام: bash Audio/tts_piper.sh script.txt out.wav [ar_JO-kareem-medium]
set -euo pipefail

TEXT_FILE="${1:-}"
OUT="${2:-}"
VOICE="${3:-ar_JO-kareem-medium}"

if [ -z "$TEXT_FILE" ] || [ -z "$OUT" ]; then
  echo "الاستخدام: bash Audio/tts_piper.sh script.txt out.wav [voice]"
  echo "أصوات عربية متاحة: ar_JO-kareem-medium  ar_JO-kareem-low"
  exit 1
fi
if [ ! -f "$TEXT_FILE" ]; then
  echo "مش لاقي الملف: $TEXT_FILE"
  exit 1
fi

mkdir -p "$(dirname "$OUT")"

# piper1-gpl: python3 -m piper_tts
python3 -m piper_tts -m "$VOICE" --input-file "$TEXT_FILE" -f "$OUT" --sentence-silence 0.3

echo "تم إنشاء الصوت: $OUT"

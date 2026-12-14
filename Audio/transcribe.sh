#!/usr/bin/env bash
# تحويل الكلام إلى نص + ملف ترجمة srt (Whisper محلي)
# الاستخدام: bash Audio/transcribe.sh voice.wav [model] [language]
#   model: tiny | base | small | medium | large   (الافتراضي small)
#   language: ar (الافتراضي) أو en أو غيرها
set -euo pipefail

IN="${1:-}"
MODEL="${2:-small}"
LANG_CODE="${3:-ar}"

if [ -z "$IN" ]; then
  echo "الاستخدام: bash Audio/transcribe.sh voice.wav [model] [language]"
  exit 1
fi
if [ ! -f "$IN" ]; then
  echo "مش لاقي الملف: $IN"
  exit 1
fi

OUTDIR="$(dirname "$IN")"

# whisper CLI (openai-whisper)
whisper "$IN" --model "$MODEL" --language "$LANG_CODE" \
  --output_format srt --output_dir "$OUTDIR"

echo "ملف الترجمة جاهز في: $OUTDIR"

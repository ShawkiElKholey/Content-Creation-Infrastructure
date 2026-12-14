#!/usr/bin/env bash
# تنظيف التعليق الصوتي: إزالة ضوضاء + توحيد المستوى + مونو 48kHz
# الاستخدام: bash Audio/clean_voice.sh raw.wav clean.wav
set -euo pipefail

IN="${1:-}"
OUT="${2:-}"
if [ -z "$IN" ] || [ -z "$OUT" ]; then
  echo "الاستخدام: bash Audio/clean_voice.sh raw.wav clean.wav"
  exit 1
fi
if [ ! -f "$IN" ]; then
  echo "مش لاقي الملف: $IN"
  exit 1
fi

mkdir -p "$(dirname "$OUT")"

ffmpeg -y -hide_banner -loglevel error -i "$IN" \
  -af "highpass=f=80,afftdn=nf=-25,acompressor=threshold=-18dB:ratio=3:attack=10:release=200,loudnorm=I=-16:TP=-1.5:LRA=11" \
  -ac 1 -ar 48000 -c:a pcm_s16le "$OUT"

echo "تم التنظيف: $OUT"

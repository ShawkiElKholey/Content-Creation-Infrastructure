#!/usr/bin/env bash
# يتأكد إن الأدوات الأساسية مثبتة ويطبع نسختها
set -uo pipefail

ok=0; missing=0
check() {
  local name="$1"; shift
  if command -v "$1" >/dev/null 2>&1; then
    local v
    v=$("$@" 2>&1 | head -1)
    echo "✅ $name: $v"
    ok=$((ok+1))
  else
    echo "❌ $name: مش مثبت"
    missing=$((missing+1))
  fi
}

echo "=== الأدوات الأساسية"
check "FFmpeg" ffmpeg -version
check "FFprobe" ffprobe -version
if command -v magick >/dev/null 2>&1; then check "ImageMagick" magick -version; else check "ImageMagick" convert -version; fi
check "Python" python3 --version

echo
echo "=== أدوات المشروع"
python3 -c "import piper" 2>/dev/null && echo "✅ Piper (piper-tts)" || echo "❌ Piper (pip install piper-tts)"
command -v whisper >/dev/null 2>&1 && echo "✅ Whisper CLI" || echo "❌ Whisper (pip install -U openai-whisper)"
command -v rembg >/dev/null 2>&1 && echo "✅ rembg" || echo "❌ rembg (pip install \"rembg[cpu,cli]\")"
python3 -c "import moviepy" 2>/dev/null && echo "✅ MoviePy" || echo "❌ MoviePy (pip install moviepy)"
command -v ollama >/dev/null 2>&1 && echo "✅ Ollama" || echo "❌ Ollama (https://ollama.com/download)"

echo
echo "=== الخطوط العربية المتاحة"
if command -v fc-list >/dev/null 2>&1; then
  fc-list :lang=ar family 2>/dev/null | sort -u | head -10 || echo "(مفيش خطوط عربية — نزّل Amiri أو Cairo)"
else
  echo "(fc-list مش موجود — على ويندوز اتأكد إن الخط مثبت من Settings ← Fonts)"
fi

echo
echo "خلاص: $ok أداة أساسية شغالة، $missing ناقصة."

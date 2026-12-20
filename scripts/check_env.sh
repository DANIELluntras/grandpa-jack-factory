#!/usr/bin/env bash
# Verifica mediul de productie video din cloud (nu randeaza nimic din proiect).
# Utilizare: bash scripts/check_env.sh
set -u
pass(){ echo "PASS  $1"; }
fail(){ echo "FAIL  $1"; }

for t in python3 node npm ffmpeg ffprobe; do
  command -v "$t" >/dev/null && pass "$t: $("$t" --version 2>&1 | head -1)" || fail "$t lipseste"
done

for e in libx264 aac; do
  ffmpeg -hide_banner -encoders 2>/dev/null | grep -q " $e " && pass "encoder $e" || fail "encoder $e"
done
for f in drawtext subtitles zoompan; do
  ffmpeg -hide_banner -filters 2>/dev/null | grep -q " $f " && pass "filtru $f" || fail "filtru $f"
done

for m in PIL numpy moviepy cv2 pydub; do
  python3 -c "import importlib.util as u,sys; sys.exit(0 if u.find_spec('$m') else 1)" \
    && pass "python: $m" || fail "python: $m (pip install)"
done
node -e "require('playwright')" 2>/dev/null && pass "playwright (Chromium)" || fail "playwright"
command -v nvidia-smi >/dev/null && pass "GPU" || fail "GPU (randare doar pe CPU)"

# Test MP4 real: 3s, 720p, H.264 + AAC, intr-un director temporar
tmp=$(mktemp -d)
if ffmpeg -hide_banner -loglevel error -y \
   -f lavfi -i "color=c=0x223355:s=1280x720:d=3,format=yuv420p" \
   -f lavfi -i "sine=frequency=440:duration=3" \
   -vf "drawbox=x='100+t*300':y=300:w=120:h=120:color=orange:t=fill" \
   -c:v libx264 -c:a aac -shortest "$tmp/test.mp4" \
   && [ -s "$tmp/test.mp4" ]; then
  pass "generare MP4 test ($(ffprobe -v error -show_entries format=duration -of csv=p=0 "$tmp/test.mp4")s)"
else
  fail "generare MP4 test"
fi
rm -rf "$tmp"

ls Jack-Factory-Test01.zip >/dev/null 2>&1 && pass "Jack-Factory-Test01.zip prezent" || fail "Jack-Factory-Test01.zip lipseste din radacina repo-ului"

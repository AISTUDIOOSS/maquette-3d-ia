#!/bin/bash
# Coupe une previz de 20 s en deux moitiés de 10 s (sans perte, image exacte).
# Usage : couper-en-deux.sh previz.mp4   → previz-partie-1.mp4 et previz-partie-2.mp4
set -e
IN="$1"; BASE="${IN%.*}"
ffmpeg -y -loglevel error -i "$IN" -t 10 -c:v libx264 -crf 12 -an "$BASE-partie-1.mp4"
ffmpeg -y -loglevel error -ss 10 -i "$IN" -t 10 -c:v libx264 -crf 12 -an "$BASE-partie-2.mp4"
echo "OK : $BASE-partie-1.mp4  $BASE-partie-2.mp4"

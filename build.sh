#!/usr/bin/env bash
# Build the standalone copy: static files + all audio downloaded at build time.
set -euo pipefail
rm -rf dist
mkdir -p dist/a
cp index.html 1-sum.json 1-dur.json 1-media.json 1-tx*.json dist/
awk '{print $1" "$2}' audio-sources.tsv | xargs -P 8 -n 2 sh -c 'curl -fsS --retry 3 --max-time 180 -o "dist/a/$0.mp3" "$1"'
n=$(ls dist/a | wc -l)
echo "audio files: $n"
test "$n" -ge 200
du -sh dist

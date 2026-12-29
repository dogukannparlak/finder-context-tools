#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
folder=$(mktemp -d)/AppIcon.iconset
mkdir "$folder"
for size in 16 32 128 256 512; do
  for scale in 1 2; do
    suffix=""
    if [[ $scale == 2 ]]; then suffix="@2x"; fi
    rsvg-convert -w "$((size * scale))" docs/logo.svg -o "$folder/icon_${size}x${size}$suffix.png"
  done
done
iconutil -c icns "$folder" -o src/App/AppIcon.icns

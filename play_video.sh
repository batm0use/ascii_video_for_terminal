#!/bin/bash

# sudo apt install ffmpeg jp2a
# or
# brew install ffmpeg jp2a
# and
# chmod +x play_video.sh

# Usage: ./play_video.sh video.mp4 [width] [fps]

VIDEO_PATH="$1"
WIDTH="${2:-100}"
FPS="${3:-30}"

command -v ffmpeg >/dev/null 2>&1 || { echo "Error: ffmpeg not installed."; exit 1; }
command -v jp2a >/dev/null 2>&1 || { echo "Error: jp2a not installed."; exit 1; }

if [ ! -f "$VIDEO_PATH" ]; then
    echo "Error: File '$VIDEO_PATH' not found."
    exit 1
fi

TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT

ffmpeg -loglevel quiet -i "$VIDEO_PATH" -vf fps=$FPS "$TMP_DIR/frame_%05d.jpg"

for frame in "$TMP_DIR"/frame_*.jpg; do
    clear
    jp2a --width="$WIDTH" --colors "$frame"
    sleep $(awk "BEGIN {print 1/$FPS}")
done
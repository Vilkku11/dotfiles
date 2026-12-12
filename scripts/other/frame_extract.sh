#!/bin/bash

set -euo pipefail

if [[ $# -lt 2 || $# -gt 3 ]]; then
    echo "Use: $0 <input_video> <output_folder> [fps]"
    exit 1
fi

INPUT_FILE="$1"
OUTPUT_DIR="$2"
FPS="${3:-}"

if [[ ! -f "$INPUT_FILE" ]]; then
    echo "Could not find '$INPUT'"
    exit 1
fi

mkdir -p "$OUTPUT_DIR"

if [[ -n "$FPS" ]]; then
    ffmpeg -i "$INPUT_FILE" -vf "fps=$FPS" "$OUTPUT_DIR/frame_%06d.png"
else
ffmpeg -i "$INPUT_FILE" "$OUTPUT_DIR/frame_%06d.png"
fi

#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INPUT_DIR="${1:-$SCRIPT_DIR/bundle}"
OUTPUT_DIR="${2:-$SCRIPT_DIR/restored}"
ARCHIVE_NAME="wheels.tar.gz"
SPLIT_PREFIX="wheels.tar.gz.part-"

if [[ ! -d "$INPUT_DIR" ]]; then
  echo "Bundle directory not found: $INPUT_DIR" >&2
  exit 1
fi

mkdir -p "$OUTPUT_DIR"

if [[ -f "$INPUT_DIR/$ARCHIVE_NAME" ]]; then
  cp "$INPUT_DIR/$ARCHIVE_NAME" "$OUTPUT_DIR/$ARCHIVE_NAME"
else
  cat "$INPUT_DIR"/${SPLIT_PREFIX}* > "$OUTPUT_DIR/$ARCHIVE_NAME"
fi

tar -xzf "$OUTPUT_DIR/$ARCHIVE_NAME" -C "$OUTPUT_DIR"

echo "Restored wheels to: $OUTPUT_DIR"
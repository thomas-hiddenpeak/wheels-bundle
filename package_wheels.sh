#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="${1:-$SCRIPT_DIR}"
OUTPUT_DIR="${2:-$SCRIPT_DIR/bundle}"
ARCHIVE_NAME="wheels.tar.gz"
SPLIT_PREFIX="wheels.tar.gz.part-"
SPLIT_SIZE="95m"

if [[ ! -d "$SOURCE_DIR" ]]; then
  echo "Source directory not found: $SOURCE_DIR" >&2
  exit 1
fi

mkdir -p "$OUTPUT_DIR"

echo "Packing wheels from: $SOURCE_DIR"
echo "Output directory: $OUTPUT_DIR"

tar -C "$SOURCE_DIR" \
  --exclude='./bundle' \
  --exclude='./package_wheels.sh' \
  --exclude='./restore_wheels.sh' \
  --exclude='./README.md' \
  -czf "$OUTPUT_DIR/$ARCHIVE_NAME" .

split -b "$SPLIT_SIZE" -d -a 3 "$OUTPUT_DIR/$ARCHIVE_NAME" "$OUTPUT_DIR/$SPLIT_PREFIX"
rm -f "$OUTPUT_DIR/$ARCHIVE_NAME"

cat > "$OUTPUT_DIR/manifest.txt" <<EOF
source_dir=$(realpath "$SOURCE_DIR")
archive_name=$ARCHIVE_NAME
split_prefix=$SPLIT_PREFIX
split_size=$SPLIT_SIZE
created_at=$(date -u +%Y-%m-%dT%H:%M:%SZ)
EOF

echo "Done. Split parts written to: $OUTPUT_DIR"
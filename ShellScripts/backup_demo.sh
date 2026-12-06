#!/usr/bin/env bash
# Safe backup demonstration: backs up only its own generated sample file.
set -euo pipefail
HERE="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
OUT="$HERE/output"
SRC="$OUT/demo_data"
STAMP="$(date +%Y%m%d_%H%M%S)"
ARCHIVE="$OUT/demo_backup_${STAMP}.tar.gz"
mkdir -p "$SRC"
cat > "$SRC/backup_note.txt" <<'NOTE'
Sample data created by backup_demo.sh for shell scripting practice.
NOTE
tar -czf "$ARCHIVE" -C "$OUT" demo_data
echo "Backup created: $ARCHIVE"
echo "Archive contents:"
tar -tzf "$ARCHIVE"

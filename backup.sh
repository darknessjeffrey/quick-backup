#!/usr/bin/env bash
# Made by Lucifer
# Telegram: @LuciferXFighter
# quick-backup
# Problem: you are afraid of losing your files, but backups feel like work.
# This script makes a timestamped compressed backup of any folder with
# one command, so you always know when the backup was made.
#
# Usage:
#   ./backup.sh <folder> [destination]
#   ./backup.sh ~/Documents
#   ./backup.sh ~/Projects/my-app ~/backups

set -euo pipefail

SRC="${1:-}"
DEST="${2:-$HOME/backups}"

if [ -z "$SRC" ]; then
    echo "Usage: $0 <folder> [destination]"
    echo "Example: $0 ~/Documents"
    exit 1
fi

SRC="${SRC%/}"

if [ ! -d "$SRC" ]; then
    echo "Not a folder: $SRC"
    exit 1
fi

mkdir -p "$DEST"

NAME=$(basename "$SRC")
STAMP=$(date +%Y-%m-%d_%H-%M)
ARCHIVE="$DEST/${NAME}_${STAMP}.tar.gz"

tar -czf "$ARCHIVE" -C "$(dirname "$SRC")" "$NAME"

echo "Backup saved:"
echo "  $ARCHIVE"
ls -lh "$ARCHIVE"

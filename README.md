# quick-backup

## The problem
You are afraid of losing your files, but making backups feels like work, so it never happens.

## What it does
Makes a timestamped compressed backup of any folder with one command. The archive is named after the folder and the date/time, so you always know when the backup was made.

## Requirements
- Linux / macOS
- `tar`, `gzip` (pre-installed)

## Usage
```bash
chmod +x backup.sh
./backup.sh <folder> [destination]
```

## Examples
```bash
./backup.sh ~/Documents
./backup.sh ~/Projects/my-app ~/backups
```

Backups go to `~/backups` by default, as `Documents_2026-12-06_07-13.tar.gz`.

## License
MIT

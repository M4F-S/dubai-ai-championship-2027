#!/usr/bin/env bash
# scripts/daily_rclone_backup.sh
# Automated daily versioned Google Drive backup for Dubai AI Championship 2026-2027
# Safe against accidental deletion via --backup-dir + atomic SQLite .backup snapshots.

set -euo pipefail

export PATH="/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:${PATH:-}"

RCLONE_BIN="${RCLONE_BIN:-$(command -v rclone || true)}"
if [[ -z "$RCLONE_BIN" ]]; then
  echo "[ERROR] rclone binary not found in PATH" >&2
  exit 1
fi

REMOTE="${RCLONE_REMOTE:-gdrive:Dubai_AI_Championship_2027}"
HOST_TAG="${BACKUP_HOST_TAG:-$(uname -s | tr '[:upper:]' '[:lower:]')_$(hostname -s)}"
DATE_DAY="$(date -u +%Y-%m-%d)"
STAMP="$(date -u +%Y-%m-%d_%H%M%SZ)"
WORK_TMP="$(mktemp -d)"
trap 'rm -rf "$WORK_TMP"' EXIT

EXCLUDES=(
  --exclude ".git/**"
  --exclude "target/**"
  --exclude "node_modules/**"
  --exclude ".next/**"
  --exclude "build/**"
  --exclude "__pycache__/**"
  --exclude ".pytest_cache/**"
  --exclude "*.o"
  --exclude "*.pyc"
  --exclude ".DS_Store"
)

echo "=================================================================="
echo " DUBAI AI CHAMPIONSHIP DAILY RCLONE BACKUP ($STAMP)"
echo " Host Tag: $HOST_TAG | Remote: $REMOTE"
echo "=================================================================="

sync_dir() {
  local src="$1"
  local label="$2"
  if [[ -d "$src" ]]; then
    echo "[*] Syncing $src -> $REMOTE/${HOST_TAG}_live/$label ..."
    "$RCLONE_BIN" sync "$src" "$REMOTE/${HOST_TAG}_live/$label" \
      --backup-dir "$REMOTE/version_history/${HOST_TAG}/${STAMP}/$label" \
      --fast-list \
      --transfers 4 \
      --checkers 8 \
      --retries 3 \
      "${EXCLUDES[@]}"
    echo "[OK] Synced $label"
  else
    echo "[SKIP] Directory not found: $src"
  fi
}

# 1. Sync repositories based on host layout (macOS Desktop vs Mini-PC multi-user)
if [[ "$(uname -s)" == "Darwin" ]]; then
  sync_dir "/Users/mohamedfathy/Desktop/Dubai" "Dubai"
  sync_dir "/Users/mohamedfathy/Desktop/taryaq-agent" "taryaq-agent"
  sync_dir "/Users/mohamedfathy/Desktop/qala-agent" "qala-agent"
  sync_dir "/Users/mohamedfathy/Desktop/nibras-agent" "nibras-agent"

  # Atomic SQLite backup of central ~/.gomaa/gomaa.db
  if [[ -f "$HOME/.gomaa/gomaa.db" ]]; then
    sqlite3 "$HOME/.gomaa/gomaa.db" ".backup '$WORK_TMP/gomaa_${DATE_DAY}.db'"
    "$RCLONE_BIN" copyto "$WORK_TMP/gomaa_${DATE_DAY}.db" \
      "$REMOTE/daily_db_snapshots/mac/gomaa_${DATE_DAY}.db"
    echo "[OK] Atomic snapshot uploaded: gomaa_${DATE_DAY}.db"
  fi
else
  # Linux Minisforum UM790 Pro (runs as root so colleague repos are backed up without exposing rclone.conf)
  sync_dir "/home/mo237/championship/master" "mo237/master"
  sync_dir "/home/mo237/championship/taryaq-agent" "mo237/taryaq-agent"
  sync_dir "/home/qala_dev/qala-agent" "qala_dev/qala-agent"
  sync_dir "/home/nibras_dev/nibras-agent" "nibras_dev/nibras-agent"

  # Atomic snapshots of any SQLite DBs on the Mini-PC
  DB_SNAP_DIR="$WORK_TMP/dbs"
  mkdir -p "$DB_SNAP_DIR"
  DB_COUNT=0
  for db in \
    /home/mo237/championship/master/corpus/*.db \
    /home/mo237/championship/master/data/*.db \
    /home/mo237/championship/taryaq-agent/corpus/*.db; do
    if [[ -f "$db" ]]; then
      base="$(basename "$db")"
      sqlite3 "$db" ".backup '$DB_SNAP_DIR/${base}'"
      DB_COUNT=$((DB_COUNT + 1))
    fi
  done
  if [[ "$DB_COUNT" -gt 0 ]]; then
    tar -czf "$WORK_TMP/minipc_dbs_${DATE_DAY}.tar.gz" -C "$DB_SNAP_DIR" .
    "$RCLONE_BIN" copyto "$WORK_TMP/minipc_dbs_${DATE_DAY}.tar.gz" \
      "$REMOTE/daily_db_snapshots/minipc/minipc_dbs_${DATE_DAY}.tar.gz"
    echo "[OK] Uploaded $DB_COUNT atomic Mini-PC SQLite DB snapshots"
  fi
fi

# 2. Write backup heartbeat marker to Google Drive
printf '{"host":"%s","timestamp_utc":"%s","status":"OK"}\n' "$HOST_TAG" "$STAMP" > "$WORK_TMP/last_backup_${HOST_TAG}.json"
"$RCLONE_BIN" copyto "$WORK_TMP/last_backup_${HOST_TAG}.json" "$REMOTE/backup_status/last_backup_${HOST_TAG}.json"

echo "[SUCCESS] Daily rclone backup completed cleanly at $STAMP"

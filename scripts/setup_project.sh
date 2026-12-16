#!/usr/bin/env bash
# setup_project.sh
# Purpose: create a set of project directories and log what happened.
# Demonstrates: variables, conditionals, loops, and logging.
# Usage:   ./scripts/setup_project.sh [base_dir] [dir1 dir2 ...]
# Example: ./scripts/setup_project.sh ~/demo src docs tests

# ---------- Variables ----------
BASE_DIR="${1:-$HOME/demo_project}"      # first argument, or a default
LOG_FILE="setup.log"                      # log file name
DATE_NOW="$(date '+%Y-%m-%d %H:%M:%S')"   # current timestamp

# Remaining arguments are folder names; use defaults if none were given
if [ "$#" -gt 1 ]; then
  shift
  FOLDERS=("$@")
else
  FOLDERS=(src docs tests logs)
fi

# ---------- Function: write a line to the log ----------
log() {
  echo "[$(date '+%H:%M:%S')] $1" | tee -a "$BASE_DIR/$LOG_FILE"
}

# ---------- Conditional: create base directory if missing ----------
if [ ! -d "$BASE_DIR" ]; then
  mkdir -p "$BASE_DIR"
  echo "Created base directory: $BASE_DIR"
else
  echo "Base directory already exists: $BASE_DIR"
fi

log "Setup started on $DATE_NOW"

# ---------- Loop: create each folder ----------
COUNT=0
for folder in "${FOLDERS[@]}"; do
  if [ -d "$BASE_DIR/$folder" ]; then
    log "SKIP   $folder (already exists)"
  else
    mkdir -p "$BASE_DIR/$folder"
    log "CREATED $folder"
    COUNT=$((COUNT + 1))
  fi
done

# ---------- Summary ----------
log "Finished. $COUNT new folder(s) created."
echo "---- Final structure ----"
ls -l "$BASE_DIR"

#!/usr/bin/env bash
# run_all_tasks_mac.sh - macOS version. Runs every task and saves
# real output into artifacts/ as evidence.
# Usage: ./scripts/run_all_tasks_mac.sh (run from the repo root)

set -u
REPO_ROOT="$(pwd)"
ART="$REPO_ROOT/artifacts"
LAB="$HOME/linux-lab"
mkdir -p "$ART" "$LAB"

run() {
  local logfile="$1"; shift
  { echo "\$ $*"; eval "$@" 2>&1; echo; } | tee -a "$ART/$logfile"
}

rm -f "$ART"/0[1-7]_*.txt

echo "=== 1. PACKAGE INSTALLATION (Homebrew) ==="
if command -v brew >/dev/null 2>&1; then
  run 01_packages.txt "brew --version"
  run 01_packages.txt "brew install tree htop"
  run 01_packages.txt "which tree htop"
  run 01_packages.txt "brew list --versions tree htop"
else
  echo "Homebrew not found. Install from https://brew.sh then re-run." | tee -a "$ART/01_packages.txt"
fi

echo "=== 2. DIRECTORY NAVIGATION ==="
run 02_navigation.txt "pwd"
run 02_navigation.txt "cd $LAB && pwd"
run 02_navigation.txt "mkdir -p $LAB/projects/web/css $LAB/projects/web/js"
run 02_navigation.txt "cd $LAB/projects/web/css && pwd"
run 02_navigation.txt "cd ../js && pwd"
run 02_navigation.txt "cd /etc && pwd && ls | head -n 10"
run 02_navigation.txt "ls /var | head -n 10"
run 02_navigation.txt "ls /tmp | head -n 10"
run 02_navigation.txt "tree -L 3 $LAB"

echo "=== 3. FILE & DIRECTORY MANAGEMENT ==="
cd "$LAB" || exit 1
run 03_files.txt "touch notes.txt fruits.txt old.txt"
run 03_files.txt "printf 'apple\nbanana\napple\ncherry\nbanana\nmango\n' > fruits.txt"
run 03_files.txt "cp fruits.txt fruits_backup.txt"
run 03_files.txt "mv old.txt archive.txt"
run 03_files.txt "cat fruits.txt"
run 03_files.txt "head -n 2 fruits.txt"
run 03_files.txt "tail -n 2 fruits.txt"
run 03_files.txt "find $LAB -name '*.txt'"
run 03_files.txt "grep 'apple' fruits.txt"
run 03_files.txt "rm archive.txt"
run 03_files.txt "rm -r projects/web/css"
run 03_files.txt "ls -l"

echo "=== 4. PERMISSIONS & OWNERSHIP ==="
run 04_permissions.txt "touch secret.txt"
run 04_permissions.txt "ls -l secret.txt"
run 04_permissions.txt "chmod 600 secret.txt && ls -l secret.txt"
run 04_permissions.txt "chmod 755 $REPO_ROOT/scripts/run_all_tasks_mac.sh && ls -l $REPO_ROOT/scripts/run_all_tasks_mac.sh"
echo ">> chown needs your Mac password (sudo)"
run 04_permissions.txt "sudo chown root:wheel secret.txt && ls -l secret.txt"
run 04_permissions.txt "sudo chown \$USER secret.txt && ls -l secret.txt"
run 04_permissions.txt "whoami && id"

echo "=== 5. PROCESS & SYSTEM MONITORING ==="
run 05_monitoring.txt "ps aux | head -n 8"
run 05_monitoring.txt "top -l 1 | head -n 12"
run 05_monitoring.txt "df -h"
run 05_monitoring.txt "vm_stat | head -n 8"
run 05_monitoring.txt "sysctl hw.memsize"
run 05_monitoring.txt "uptime"
run 05_monitoring.txt "sleep 60 & echo started PID \$!; ps -p \$! ; kill \$!; echo killed"

echo "=== 6. NETWORKING ==="
run 06_networking.txt "ping -c 3 8.8.8.8"
run 06_networking.txt "ifconfig | head -n 15"
run 06_networking.txt "netstat -an | grep LISTEN | head -n 10"
run 06_networking.txt "lsof -nP -iTCP -sTCP:LISTEN | head -n 10"

echo "=== 7. PIPES & REDIRECTION ==="
run 07_redirection.txt "ls -l > ls_output.txt && cat ls_output.txt"
run 07_redirection.txt "echo 'appended line' >> ls_output.txt && tail -n 2 ls_output.txt"
run 07_redirection.txt "ls /nonexistent 2> errors.txt; cat errors.txt"
run 07_redirection.txt "sort fruits.txt | uniq > unique_fruits.txt && cat unique_fruits.txt"
run 07_redirection.txt "sort fruits.txt | uniq -c | sort -nr"
run 07_redirection.txt "cat /etc/passwd | awk -F: '{print \$1}' | sort | head -n 5"
run 07_redirection.txt "grep -c 'a' fruits.txt"

echo "=== 8. COPY LAB FILES INTO artifacts/ ==="
cp "$LAB"/fruits.txt "$LAB"/unique_fruits.txt "$LAB"/ls_output.txt "$LAB"/errors.txt "$ART"/ 2>/dev/null

echo "Done. Evidence saved in $ART"

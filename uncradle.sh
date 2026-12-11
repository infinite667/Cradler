#!/usr/bin/env bash
# restore-vm.sh — undo the v3 changes. Run inside the Windows VM (Git Bash / WSL).
set -euo pipefail

DEST='C:\ProgramData\Microsoft\Windows\Caches\svc.exe'
TASK_PATH='Microsoft\Windows\DeviceSync\DeviceSyncSvc'

# 1. kill running instances
powershell -NoProfile -Command "Get-Process svc -ErrorAction SilentlyContinue | Stop-Process -Force"

# 2. delete scheduled task
schtasks /delete /tn "$TASK_PATH" /f || true

# 3. delete payload
cmd /c "del /f /q \"$DEST\"" || true

# 4. restore prefetch to normal
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management\PrefetchParameters" \
  /v EnablePrefetcher /t REG_DWORD /d 3 /f

echo "[+] restored"
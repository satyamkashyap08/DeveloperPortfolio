#!/usr/bin/env bash
# Run from repository root: bash Linux/collect_system_profile.sh
set -u
mkdir -p Linux
OUT="Linux/system_profile.txt"
{
  echo "LINUX SYSTEM PROFILE"
  echo "Generated: $(date)"
  echo
  echo "[USER]"; whoami 2>&1; id 2>&1
  echo
  echo "[HOSTNAME]"; hostname 2>&1
  echo
  echo "[OPERATING SYSTEM]"
  if [[ -r /etc/os-release ]]; then cat /etc/os-release; else uname -a; fi
  echo
  echo "[KERNEL]"; uname -a 2>&1
  echo
  echo "[UPTIME]"; uptime 2>&1
  echo
  echo "[MEMORY]"
  if command -v free >/dev/null 2>&1; then free -h; else echo "free unavailable"; fi
  echo
  echo "[DISK]"; df -h 2>&1
  echo
  echo "[CURRENT DIRECTORY]"; pwd
  echo
  echo "[FILES]"; ls -lah 2>&1
  echo
  echo "[NETWORK]"
  if command -v ip >/dev/null 2>&1; then ip addr; else echo "ip command unavailable"; fi
} > "$OUT"
echo "System profile saved to $OUT"

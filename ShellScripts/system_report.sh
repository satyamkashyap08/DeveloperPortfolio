#!/usr/bin/env bash
set -u
echo "========== SYSTEM REPORT =========="
echo "Date: $(date)"
echo "User: $(whoami)"
echo "Hostname: $(hostname)"
echo "Directory: $(pwd)"
echo
echo "--- Operating System ---"
if [[ -r /etc/os-release ]]; then . /etc/os-release; echo "${PRETTY_NAME:-Unknown Linux}"; else uname -s; fi
echo
echo "--- Uptime ---"; uptime
echo
echo "--- Memory ---"
if command -v free >/dev/null 2>&1; then free -h; else echo "free unavailable"; fi
echo
echo "--- Disk usage ---"; df -h .
echo "==================================="

#!/usr/bin/env bash

set -euo pipefail

echo "=================================="
echo "       SYSTEM INFORMATION"
echo "=================================="

echo
echo "Current User: $(id -un)"
echo "Effective UID: $(id -u)"

echo
echo "Hostname: $(hostname)"
echo "Kernel Release: $(uname -r)"

echo
echo "System Date: $(date --iso-8601=seconds)"

echo
echo "Disk Usage:"
df -h /

echo
echo "Memory Usage:"
free -h

echo
echo "Docker Daemon Status:"

if command -v docker >/dev/null 2>&1; then
    if docker info >/dev/null 2>&1; then
        echo "Docker daemon is running."
    else
        echo "Docker daemon is not running or is inaccessible."
    fi
else
    echo "Docker CLI is not installed."
fi

echo
echo "=================================="
echo "     END OF SYSTEM INFORMATION"
echo "=================================="


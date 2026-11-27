#!/usr/bin/env bash
set -euo pipefail
usage=$(df -P / | awk 'NR == 2 {sub(/%$/, "", $5); print $5}')
[[ $usage =~ ^[0-9]+$ ]] || { echo 'Could not read root usage.' >&2; exit 1; }
if (( usage > 80 )); then
    echo "WARNING: root filesystem is ${usage}% used"
else
    echo "OK: root filesystem is ${usage}% used"
fi

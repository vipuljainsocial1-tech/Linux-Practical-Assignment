#!/usr/bin/env bash
set -euo pipefail
[[ $# == 1 && -n $1 ]] || { echo 'Usage: server_health.sh PROCESS_NAME' >&2; exit 2; }
process=$1
here=$(cd -- "$(dirname -- "$0")" && pwd -P)
report="$here/server_report.txt"
tmp=$(mktemp "$here/.server_report.XXXXXX")
trap 'rm -f -- "$tmp"' EXIT
{
    printf 'Server health report | '; date -Is
    printf 'Hostname: '; hostname
    printf 'Uptime: '; uptime -p
    df -hP /
    "$here/../Part-3-Shell-Scripting/disk_alert.sh"
    free -h | awk '$1 == "Mem:" {print "Available memory:", $7}'
    echo 'Top five processes by CPU (lifetime average)'
    ps -eo pid,comm,pcpu --sort=-pcpu | sed -n '1,6p'
    # Compare the plain comm field literally; the argument is not a regex.
    if ps -e -o comm= | awk -v name="$process" '$0 == name {seen=1} END {exit !seen}'; then
        echo "Running: $process"
    else
        echo "ALERT: $process is not running"
    fi
} > "$tmp"
mv -- "$tmp" "$report"
cat "$report"

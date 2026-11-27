#!/usr/bin/env bash
set -eu
[[ $# == 1 && -f $1 && -r $1 ]] || { echo 'Usage: log_summary.sh READABLE_LOG' >&2; exit 2; }
# The supplied logs start with a severity or a timestamp followed by severity.
awk '{
    level = ($1 ~ /^[0-9][0-9]:[0-9][0-9]:[0-9][0-9]$/ ? $2 : $1)
    count[level]++
}
END {
    printf "ERROR %d\nWARNING %d\nINFO %d\n", count["ERROR"], count["WARNING"], count["INFO"]
    if (count["ERROR"] > 3) print "ALERT: more than 3 ERROR entries"
}' "$1"

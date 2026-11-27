#!/usr/bin/env bash
set -eu
log=${1:?Usage: grep_tasks.sh SERVER_LOG}
test -r "$log"
printf '%s\n' 'ERROR entries'
grep '^ERROR ' "$log" || [[ $? == 1 ]]
printf '\n%s\n' 'ERROR count'
awk '$1 == "ERROR"' "$log" | wc -l
printf '\n%s\n' 'WARNING entries'
grep '^WARNING ' "$log" || [[ $? == 1 ]]
printf '\n%s\n' 'Database matches'
grep -F 'Database' "$log" || [[ $? == 1 ]]
printf '\n%s\n' 'First five lines'
head -n 5 "$log"
printf '\n%s\n' 'Last three lines'
tail -n 3 "$log"
printf '\n%s\n' 'Case-insensitive error matches'
grep -i 'error' "$log" || [[ $? == 1 ]]

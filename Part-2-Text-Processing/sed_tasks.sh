#!/usr/bin/env bash
set -eu
log=${1:?Usage: sed_tasks.sh SERVER_LOG [OUTPUT_DIRECTORY]}
out=${2:-.}
mkdir -p -- "$out"
dest="$out/server_critical.log"
if [[ "$log" -ef "$dest" ]]; then
    echo 'Choose a destination separate from the input.' >&2
    exit 1
fi
sed 's/^ERROR /CRITICAL /' "$log" > "$dest"
cat "$dest"

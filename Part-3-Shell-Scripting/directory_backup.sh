#!/usr/bin/env bash
set -eu
[[ $# == 1 && -d $1 ]] || { echo 'Usage: directory_backup.sh EXISTING_DIRECTORY' >&2; exit 2; }
source_dir=$(realpath -e -- "$1")
destination=$(pwd -P)
if [[ $source_dir == / || $destination == "$source_dir" || $destination == "$source_dir/"* ]]; then
    echo 'Run from an output directory outside the source directory.' >&2
    exit 2
fi
name=$(basename -- "$source_dir")
archive=$(mktemp -- "./${name}-$(date -u +%Y%m%dT%H%M%SZ)-XXXXXX.tar.gz")
if tar -czf "$archive" -C "$(dirname -- "$source_dir")" -- "$name" && tar -tzf "$archive" >/dev/null; then
    echo "Backup verified: $archive"
else
    rm -f -- "$archive"
    echo 'Backup failed.' >&2
    exit 1
fi

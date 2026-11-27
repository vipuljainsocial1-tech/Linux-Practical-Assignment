#!/usr/bin/env bash
set -eu
[[ $# == 1 ]] || { echo 'Usage: file_check.sh PATH' >&2; exit 2; }
path=$1
if [[ ! -e $path ]]; then
    echo "Missing: $path"
    exit 1
fi
echo "Exists: $path"
if [[ -r $path ]]; then echo 'Readable: yes'; else echo 'Readable: no'; fi
if [[ -w $path ]]; then echo 'Writable: yes'; else echo 'Writable: no'; fi

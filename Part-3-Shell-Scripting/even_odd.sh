#!/usr/bin/env bash
set -eu
if (( $# == 1 )); then
    number=$1
elif (( $# == 0 )); then
    read -r -p 'Enter an integer: ' number
else
    echo 'Usage: even_odd.sh [INTEGER]' >&2
    exit 2
fi
if [[ ! $number =~ ^[+-]?[0-9]+$ ]]; then
    echo 'Expected a whole decimal integer.' >&2
    exit 2
fi
# Only the last digit determines parity, even for very large integers.
if (( ${number: -1} % 2 == 0 )); then
    echo "$number is even"
else
    echo "$number is odd"
fi

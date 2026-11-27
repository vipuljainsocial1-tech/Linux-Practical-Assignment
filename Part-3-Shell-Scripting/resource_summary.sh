#!/usr/bin/env bash
set -eu
printf 'Hostname: '; hostname
printf 'Uptime: '; uptime -p
free -h
echo 'Top five processes by CPU (lifetime average)'
ps -eo pid,comm,pcpu --sort=-pcpu | head -n 6

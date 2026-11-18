#!/usr/bin/env bash
set -euo pipefail

printf 'Host: %s\n' "$(hostname)"
printf 'Date: %s\n' "$(date -Is)"
printf '\nDisk usage (root):\n'
df -h /
printf '\nMemory:\n'
free -h
# TODO: uptime, küszöb, exit code, egyszerű teszt

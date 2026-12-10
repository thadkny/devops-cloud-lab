#!/bin/bash

SCRIPT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd) || exit 1

output=$(bash "$SCRIPT_DIR/../scripts/disk-check.sh")
status=$?

if [[ "$status" -ne 0 ]]; then
    echo "FAIL: Script execution failed"
    exit 1
fi

if [[ "$output" != *"disk usage"* ]]; then
    echo "FAIL: Missing header"
    exit 1
fi

if ! grep -Eq '[[:space:]][0-9]+%[[:space:]]+/[[:space:]]*$' <<< "$output"; then
    echo "FAIL: Missing disk usage data"
    exit 1
fi

echo "PASS: disk-check.sh"
exit 0

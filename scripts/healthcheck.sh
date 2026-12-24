#!/usr/bin/env bash

set -euo pipefail

target_url="${1:-http://localhost:8080}"

echo "=================================="
echo "       APPLICATION HEALTH CHECK"
echo "=================================="

echo
echo "Checking URL: $target_url"

if http_status=$(curl -sS -o /dev/null -w "%{http_code}" --connect-timeout 3 --max-time 5 "$target_url"); then
    if [[ "$http_status" == "200" ]]; then
        echo "Health check successful!"
        echo "HTTP Status: $http_status"
        exit 0
    else
        echo "Health check failed!"
        echo "HTTP Status: $http_status"
        exit 1
    fi
else
    echo "Health check failed!"
    echo "Unable to connect to: $target_url"
    exit 1
fi


#!/bin/bash
export LC_ALL=C
umask 077
url="${1:-https://example.com}"
status=$(curl -s -o /dev/null -w "%{http_code}" --max-time 10 "$url")
echo "HTTP probe"
echo "HTTP Status Code: $status"
if [ "$status" = "200" ]; then
    echo "Website status: Healthy"
    exit 0
else
    echo "WARNING: Website health check failed!"
    exit 1
fi

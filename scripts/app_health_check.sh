#!/bin/bash

URL="${1:-https://www.google.com}"
CODE=$(curl -s -o /dev/null -w "%{http_code}" --max-time 10 "$URL")
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

if [ "$CODE" -ge 200 ] && [ "$CODE" -lt 400 ]; then
    echo "[$TIMESTAMP] UP - $URL returned HTTP $CODE"
else
    echo "[$TIMESTAMP] DOWN - $URL returned HTTP $CODE"
fi

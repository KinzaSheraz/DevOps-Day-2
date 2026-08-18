#!/bin/bash

URL="http://127.0.0.1:8080"
LOG_FILE="$HOME/day2-devops/logs/health-check.log"

TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

if curl -s --fail "$URL" > /dev/null; then
    echo "$TIMESTAMP - HEALTHY - $URL" >> "$LOG_FILE"
else
    echo "$TIMESTAMP - UNHEALTHY - $URL" >> "$LOG_FILE"
fi

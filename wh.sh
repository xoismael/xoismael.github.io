#!/bin/sh
ALERT="$1"
URL="${3:-http://127.0.0.1:5000/}"
curl -sS -m 10 -X POST -H 'Content-Type: application/json' \
  --data-binary @"$ALERT" "$URL" >> /var/ossec/logs/integrations.log 2>&1

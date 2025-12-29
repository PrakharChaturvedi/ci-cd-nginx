#!/bin/bash

APP_URL="http://localhost/health"

echo "🔍 Checking application health..."

STATUS=$(curl -s -o /dev/null -w "%{http_code}" $APP_URL)

if [ "$STATUS" -eq 200 ]; then
  echo "App is healthy"
  exit 0
else
  echo "App health check failed (status: $STATUS)"
  exit 1
fi

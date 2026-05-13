#!/bin/bash

URL="http://localhost:3000/health"

STATUS=$(curl -o /dev/null -s -w "%{http_code}" $URL)

if [ "$STATUS" == "200" ]; then
    echo "Application healthy"
else
    echo "Health check failed"
    exit 1
fi
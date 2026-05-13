#!/bin/bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

LOG_DIR="$PROJECT_ROOT/logs"
LOG_FILE="$LOG_DIR/deploy.log"
APP_DIR="$PROJECT_ROOT/app"
PORT=${PORT:-3000}

mkdir -p "$LOG_DIR"

echo "===================================" | tee -a "$LOG_FILE"
echo "Starting deployment..." | tee -a "$LOG_FILE"
echo "===================================" | tee -a "$LOG_FILE"

if [ ! -d "$APP_DIR" ]; then
    echo "ERROR: Application folder not found: $APP_DIR" | tee -a "$LOG_FILE"
    exit 1
fi

cd "$APP_DIR"

echo "Current directory: $(pwd)" | tee -a "$LOG_FILE"

[ -f "package.json" ] || { echo "ERROR: package.json not found" | tee -a "$LOG_FILE"; exit 1; }
[ -f "server.js" ] || { echo "ERROR: server.js not found" | tee -a "$LOG_FILE"; exit 1; }

echo "Installing dependencies..." | tee -a "$LOG_FILE"
npm install >> "$LOG_FILE" 2>&1

echo "Stopping old Node.js processes..." | tee -a "$LOG_FILE"
pkill -f "node server.js" || true
sleep 2

echo "Starting Node.js application..." | tee -a "$LOG_FILE"

nohup node server.js > app.log 2>&1 &

sleep 5

if curl -s --connect-timeout 5 --max-time 10 "http://localhost:$PORT/health" > /dev/null; then
    echo "Application started successfully" | tee -a "$LOG_FILE"
else
    echo "ERROR: Application failed to start" | tee -a "$LOG_FILE"
    echo "Check $APP_DIR/app.log for details" | tee -a "$LOG_FILE"
    exit 1
fi

echo "Deployment completed successfully" | tee -a "$LOG_FILE"
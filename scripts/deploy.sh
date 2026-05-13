#!/bin/bash

set -euo pipefail

APP_DIR="/opt/nodeapp"
LOG_FILE="/tmp/deploy.log"

echo "Starting deployment" | tee -a $LOG_FILE

mkdir -p $APP_DIR

git clone https://github.com/company/nodeapp.git $APP_DIR/app || true

cd $APP_DIR/app

npm install
npm run build

echo "Deployment completed successfully" | tee -a $LOG_FILE
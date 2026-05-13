#!/bin/bash

set -euo pipefail

LOG_FILE="/var/log/devops-setup.log"

echo "Starting environment setup" | tee -a $LOG_FILE

sudo apt-get update
sudo apt-get install -y docker.io nginx nodejs npm git curl

echo "Environment setup completed successfully" | tee -a $LOG_FILE
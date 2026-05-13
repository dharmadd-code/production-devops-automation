#!/bin/bash

LOG_DIR="/opt/nodeapp/logs"

find $LOG_DIR -name "*.log" -mtime +7 -exec gzip {} \;

find $LOG_DIR -name "*.gz" -mtime +30 -delete

echo "Log rotation completed"
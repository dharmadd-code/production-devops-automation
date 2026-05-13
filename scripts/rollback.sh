#!/bin/bash

set -euo pipefail

RELEASE_DIR="./releases"

echo "Rollback initiated"

PREVIOUS_RELEASE=$(ls -dt $RELEASE_DIR/* | sed -n '2p')

if [ -z "$PREVIOUS_RELEASE" ]; then
    echo "No previous release found"
    exit 1
fi

echo "Rolling back to: $PREVIOUS_RELEASE"

ln -sfn "$PREVIOUS_RELEASE" "$RELEASE_DIR/current"

echo "Rollback completed successfully"
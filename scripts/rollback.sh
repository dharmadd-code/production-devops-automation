#!/bin/bash

echo "Rollback initiated"

PREVIOUS_RELEASE=$(ls -dt /opt/nodeapp/releases/* | sed -n '2p')

ln -sfn $PREVIOUS_RELEASE /opt/nodeapp/releases/current

systemctl restart nodeapp

echo "Rollback completed"
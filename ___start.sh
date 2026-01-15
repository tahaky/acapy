#!/bin/bash
 
set -euxo pipefail
 
echo "Starting agent with endpoint(s):"
 
 
aca-py start \
    --auto-provision \
    --label "ttssid-mediator" \
    --inbound-transport http 0.0.0.0 9001 \
    --inbound-transport ws 0.0.0.0 9002 \
    --outbound-transport ws \
    --open-mediation \
    --outbound-transport http \
    --emit-new-didcomm-prefix \
    --admin 0.0.0.0 9003 \
    --admin-insecure-mode \
    --endpoint https://ttssid-mediator.turktelekom.com.tr wss://ttssid-mediatorws.turktelekom.com.tr \
    --enable-undelivered-queue \
    --connections-invite \
    --invite-multi-use \
    --debug-connections \
    --genesis-file /genesis.txt \
    --auto-ping-connection \
    --auto-accept-invites \
    --auto-accept-requests

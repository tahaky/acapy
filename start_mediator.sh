#!/bin/bash
 
set -euxo pipefail
 
echo "Starting agent with endpoint(s):"
 
 
aca-py start \
    --auto-provision \
    --label "ttssid-mediator" \
    --inbound-transport http 0.0.0.0 8030 \
    --inbound-transport ws 0.0.0.0 8031 \
    --outbound-transport ws \
    --open-mediation \
    --outbound-transport http \
    --emit-new-didcomm-prefix \
    --admin 0.0.0.0 8032 \
    --admin-insecure-mode \
    --endpoint http://95.6.82.50:8030 ws://95.6.82.50:8031 \
    --enable-undelivered-queue \
    --connections-invite \
    --invite-multi-use \
    --debug-connections \
    --genesis-file /genesis.txt \
    --auto-ping-connection \
    --auto-accept-invites \
    --auto-accept-requests

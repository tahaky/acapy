#!/bin/bash
 
set -euxo pipefail
 
echo "Starting agent with endpoint(s):"
 
 
aca-py start \
    --endpoint http://95.6.82.50:9020 ws://95.6.82.50:9021 \
    --label tt-issuer.agent \
    --inbound-transport http 0.0.0.0 9020 \
    --inbound-transport ws 0.0.0.0 9021 \
    --outbound-transport ws \
    --outbound-transport http \
    --admin 0.0.0.0 9080 \
    --admin-insecure-mode \
    --wallet-type askar \
    --wallet-name id_mng_issuer_db \
    --wallet-key omerfaruk \
    --seed 000000000000000000000000Trustee1 \
    --preserve-exchange-records \
    --auto-provision \
    --genesis-file /genesis.txt \
    --trace-target log \
    --trace-tag acapy.events \
    --trace-label faber.agent.trace \
    --auto-ping-connection \
    --auto-respond-messages \
    --auto-accept-invites \
    --auto-accept-requests \
    --auto-respond-credential-proposal \
    --auto-respond-credential-offer \
    --auto-verify-presentation \
    --auto-respond-credential-request \
    --auto-store-credential \
    --notify-revocation \
    --monitor-revocation-notification

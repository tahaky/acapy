#!/bin/bash
GENESIS_URL="https://explorer.testnet.ssiturkiye.bag.org.tr/genesis"
SEED="sEeFRFvcKNAj7+H9N+cPB4vSr7CnYVveuOM6a+/rmDQ="
MEDIATOR_URL="http://95.6.82.50:8030?c_i=eyJAdHlwZSI6ICJodHRwczovL2RpZGNvbW0ub3JnL2Nvbm5lY3Rpb25zLzEuMC9pbnZpdGF0aW9uIiwgIkBpZCI6ICI0MGU5NGZmMy0xY2IyLTRhZjUtYjJmMi1jM2U5NzRkZDc4MDkiLCAibGFiZWwiOiAic3NpdHVya2l5ZS1tZWRpYXRvciIsICJyZWNpcGllbnRLZXlzIjogWyJDRDczN2NrdnlueDZRSHlXbVNrelpVWUZGN1JpMTlHZmFpYVdiSHM1eW50OCJdLCAic2VydmljZUVuZHBvaW50IjogImh0dHA6Ly85NS42LjgyLjUwOjgwMzAifQ=="
aca-py start \
	    --endpoint http://95.6.82.50:9020 \
	    --label ssiturkiye.agent \
	    --inbound-transport http 0.0.0.0 9020 \
	    --outbound-transport http \
	    --admin 0.0.0.0 9080 \
	    --admin-insecure-mode \
	    --wallet-type askar \
	    --wallet-name ssiturkiye_issuer \
	    --wallet-key ssiturkiye_ayrotek \
	    --seed="$SEED" \
	    --wallet-allow-insecure-seed \
	    --replace-public-did \
	    --preserve-exchange-records \
	    --auto-provision \
	    --genesis-url "$GENESIS_URL" \
	    --trace-target log \
	    --trace-tag acapy.events \
	    --trace-label alice.agent.trace \
	    --auto-ping-connection \
	    --auto-respond-messages \
	    --auto-accept-invites \
	    --auto-accept-requests \
	    --auto-respond-credential-proposal \
	    --auto-respond-credential-offer \
	    --auto-respond-credential-request \
	    --auto-store-credential \
	    --open-mediation \
	    --mediator-invitation "$MEDIATOR_URL"

#!/bin/bash

GENESIS_URL="https://explorer.testnet.ssiturkiye.bag.org.tr/genesis"
SEED="REDACTED" 

aca-py start \
	   --endpoint http://95.6.82.50:9020 \
	      --label alice.agent \
	         --inbound-transport http 0.0.0.0 9020 \
		    --outbound-transport http \
		       --admin 0.0.0.0 9080 \
		          --admin-insecure-mode \
			     --wallet-type askar \
			        --wallet-name alice.agent420695 \
				   --wallet-key alice.agent420695 \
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
										      --auto-store-credential
 

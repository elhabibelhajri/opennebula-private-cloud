#!/usr/bin/env bash
# Run on any front-end (one1, one2 or one3). Shows the Raft state and the host.
# Expected: one leader, two followers, same TERM / INDEX / COMMIT; host "on".
sudo su - oneadmin -c "onezone show 0" | sed -n '/HA & FEDERATION/,/ZONE TEMPLATE/p'
sudo su - oneadmin -c "onehost list"
sudo ufw status | head -3

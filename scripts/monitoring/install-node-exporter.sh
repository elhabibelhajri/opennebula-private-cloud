#!/usr/bin/env bash
# Run on each of the four servers (one1, one2, one3, nfs1) as a user with sudo.
set -euo pipefail
sudo apt update
sudo apt install -y prometheus-node-exporter
systemctl is-active prometheus-node-exporter
curl -s localhost:9100/metrics | head -3

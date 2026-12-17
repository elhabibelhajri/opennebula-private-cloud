#!/usr/bin/env bash
# Run on one3 as a user with sudo. SSH is allowed BEFORE the firewall is enabled.
# Safety: a timer switches the firewall off by itself after FALLBACK_MIN minutes.
# After testing (new SSH login, cluster state, Prometheus targets), cancel it with:
#   sudo systemctl stop ufw-fallback.timer
set -euo pipefail
FALLBACK_MIN=${FALLBACK_MIN:-10}

sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow 22/tcp
sudo ufw allow from 192.168.56.11
sudo ufw allow from 192.168.56.12
sudo ufw allow from 192.168.56.20
sudo ufw allow from 192.168.56.0/24 to any port 80,443,3000,9090 proto tcp
sudo ufw show added

echo "Check that 22/tcp is listed above. Enabling in 10 seconds (Ctrl+C to abort)..."
sleep 10
sudo systemd-run --on-active="${FALLBACK_MIN}m" --unit=ufw-fallback /usr/sbin/ufw disable
sudo ufw --force enable
sudo ufw status verbose

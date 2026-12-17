#!/usr/bin/env bash
# Run on nfs1 as a user with sudo. SSH is allowed BEFORE the firewall is enabled.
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
sudo ufw allow from 192.168.56.13
sudo ufw show added

echo "Check that 22/tcp is listed above. Enabling in 10 seconds (Ctrl+C to abort)..."
sleep 10
sudo systemd-run --on-active="${FALLBACK_MIN}m" --unit=ufw-fallback /usr/sbin/ufw disable
sudo ufw --force enable
sudo ufw status verbose

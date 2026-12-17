#!/usr/bin/env bash
# Run on one1 (the hypervisor). Gives the VM network 172.16.100.0/24 internet access through NAT.
# Adds the rule only if it is missing (avoids duplicates).
# KNOWN ISSUE: this rule is NOT persistent across reboots yet (see README, "Known issues").
set -euo pipefail
RULE=(-s 172.16.100.0/24 ! -d 172.16.100.0/24 -j MASQUERADE)
if sudo iptables -t nat -C POSTROUTING "${RULE[@]}" 2>/dev/null; then
  echo "MASQUERADE rule already present"
else
  sudo iptables -t nat -A POSTROUTING "${RULE[@]}"
  echo "MASQUERADE rule added"
fi
sudo iptables -t nat -S POSTROUTING

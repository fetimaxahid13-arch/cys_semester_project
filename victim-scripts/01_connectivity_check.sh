#!/bin/bash
# Run on EITHER VM (Victim or Attacker) before starting the attack,
# to confirm the host-only network is wired up correctly.
#
# Usage: ./01_connectivity_check.sh [gateway-ip] [other-vm-ip]

GATEWAY_IP="${1:-192.168.50.1}"
OTHER_IP="$2"

echo "=== This VM's addresses ==="
ip -brief address show | grep -v "^lo"

echo
echo "=== Routing table ==="
ip route

echo
echo "=== Ping gateway ($GATEWAY_IP) ==="
ping -c 4 "$GATEWAY_IP"

if [ -n "$OTHER_IP" ]; then
  echo
  echo "=== Ping other VM ($OTHER_IP) ==="
  ping -c 4 "$OTHER_IP"
fi

echo
echo "If all pings above show 0% packet loss, the network is ready."

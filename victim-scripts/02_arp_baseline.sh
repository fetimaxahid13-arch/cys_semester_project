#!/bin/bash
# Run on the VICTIM VM BEFORE starting Ettercap, to record the real
# (clean) ARP table. Run it again DURING the attack and compare —
# the gateway's MAC address will have changed if you're being spoofed.
#
# Usage: ./02_arp_baseline.sh [gateway-ip]

GATEWAY_IP="${1:-192.168.50.1}"

echo "=== Full ARP table ==="
arp -a

echo
echo "=== Gateway entry only (save this for comparison) ==="
arp -n "$GATEWAY_IP"

echo
echo "[*] Save this output (copy/paste or screenshot) as your 'before' baseline."
echo "[*] Re-run this same script once Ettercap is poisoning — a different MAC"
echo "    next to $GATEWAY_IP means the attack is working."

#!/bin/bash
# Run on the ATTACKER VM, once per boot, before starting Ettercap.
# Turns on kernel IP forwarding so Victim traffic passes THROUGH this VM
# instead of being dropped (this is what makes it a Man-in-the-MIDDLE).

set -e

echo "[*] Enabling IP forwarding..."
sudo sysctl -w net.ipv4.ip_forward=1

VALUE=$(cat /proc/sys/net/ipv4/ip_forward)
if [ "$VALUE" = "1" ]; then
  echo "[+] IP forwarding is ON (net.ipv4.ip_forward = 1)"
else
  echo "[!] IP forwarding did NOT enable — check for errors above."
  exit 1
fi

echo
echo "To make this survive reboots, add this line to /etc/sysctl.conf:"
echo "  net.ipv4.ip_forward=1"
echo "then run: sudo sysctl -p"

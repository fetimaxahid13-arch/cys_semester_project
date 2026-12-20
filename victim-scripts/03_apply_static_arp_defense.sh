#!/bin/bash
# Run on the VICTIM VM to defend against the ARP-spoofing attack by
# pinning the gateway's IP-to-MAC mapping so forged ARP replies can't change it.
#
# Usage: sudo ./03_apply_static_arp_defense.sh <gateway-real-mac> [gateway-ip]
#
# Get <gateway-real-mac> by running this ON THE HOST computer (not the VM):
#   Linux/macOS : ifconfig vmnet1        (look for "ether")
#   Windows     : ipconfig /all          (look for "Physical Address" under the VMnet1 adapter)

set -e

REAL_MAC="$1"
GATEWAY_IP="${2:-192.168.50.1}"

if [ -z "$REAL_MAC" ]; then
  echo "Usage: sudo $0 <gateway-real-mac> [gateway-ip]"
  echo "Example: sudo $0 00:0c:29:ab:cd:ef 192.168.50.1"
  exit 1
fi

echo "[*] Pinning $GATEWAY_IP permanently to $REAL_MAC ..."
sudo arp -s "$GATEWAY_IP" "$REAL_MAC"

echo "[+] Static ARP entry applied. Verifying:"
arp -n "$GATEWAY_IP"

echo
echo "[*] This entry will NOT survive a reboot. To make it permanent,"
echo "    use the systemd unit in ../systemd/static-arp.service"
echo "[*] Now restart Ettercap against this Victim and re-check 'arp -a' —"
echo "    the MAC should stay $REAL_MAC this time."

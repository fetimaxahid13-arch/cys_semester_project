#!/bin/bash
# Run on the ATTACKER VM. Prints the interface name and IP you'll need
# for the Ettercap command and Wireshark capture in the next scripts.

echo "[*] Network interfaces on this VM:"
ip -brief address show | grep -v "^lo"

echo
echo "[*] Look for the interface showing a 192.168.50.x address (usually eth0)."
echo "    You'll pass that interface name to 02_start_ettercap.sh as an argument."

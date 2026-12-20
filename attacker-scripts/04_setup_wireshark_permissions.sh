#!/bin/bash
# Run ONCE on the ATTACKER VM so Wireshark (Kali's pre-installed copy)
# can capture packets without running as root, and without sudo each time.
# You must log out/reboot after this for the group change to take effect.

set -e

echo "[*] Adding $(whoami) to the 'wireshark' group..."
sudo usermod -aG wireshark "$(whoami)"

echo "[*] Verifying dumpcap has the right capabilities..."
if getcap /usr/bin/dumpcap | grep -q "cap_net_raw"; then
  echo "[+] dumpcap capabilities look correct."
else
  echo "[!] dumpcap is missing capture capabilities — reconfiguring..."
  sudo dpkg-reconfigure wireshark-common
  sudo usermod -aG wireshark "$(whoami)"
fi

echo
echo "[+] Done. You MUST reboot or log out/in now for group membership to apply:"
echo "    sudo reboot"
echo
echo "After rebooting, confirm with: groups   (should list 'wireshark')"

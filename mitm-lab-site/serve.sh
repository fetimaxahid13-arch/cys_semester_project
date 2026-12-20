#!/bin/bash
# Run this ON THE HOST computer, from inside this mitm-lab-site/ folder.
# Serves the fake login page on the isolated VMnet1 interface only.
#
# Usage: sudo ./serve.sh        (Linux/macOS)
# On Windows just run the python3 command below directly in an Administrator cmd/PowerShell.

HOST_IP="192.168.50.1"
PORT="80"

echo "Serving mitm-lab-site on http://${HOST_IP}:${PORT}/ (VMnet1 only)"
echo "Press Ctrl+C to stop."
python3 -m http.server "${PORT}" --bind "${HOST_IP}"

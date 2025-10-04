#!/bin/bash
# uninstall-firewall.sh - disable and reset ufw

echo "Disabling ufw..."
sudo ufw --force disable

echo "Resetting ufw rules..."
sudo ufw --force reset

echo "Done. ufw is disabled and reset."

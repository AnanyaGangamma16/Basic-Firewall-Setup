#!/bin/bash
# setup-firewall.sh - Basic ufw firewall setup for demo

set -e

echo "1) Resetting ufw to defaults..."
sudo ufw --force reset

echo "2) Setting default policies: deny incoming, allow outgoing..."
sudo ufw default deny incoming
sudo ufw default allow outgoing

echo "3) Allowing loopback (localhost) - automatic in ufw but kept for clarity..."
# ufw allows loopback by default; no command required

echo "4) Allowing SSH (port 22) - CHANGE if you use different SSH port"
sudo ufw allow 22/tcp

echo "5) Allowing HTTP (80) and HTTPS (443)"
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp

echo "6) Enabling ufw..."
sudo ufw --force enable

echo "7) Saving ufw status to firewall_rules.txt"
sudo ufw status verbose > firewall_rules.txt

echo "Setup complete. Current status:"
sudo ufw status verbose

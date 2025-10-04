 HEAD
# Basic-Firewall-Setup

# Basic Firewall Project

## Overview
A beginner-friendly firewall demo on Kali Linux using ufw. Shows secure defaults, allows SSH/HTTP/HTTPS, tests with nmap and nc, and saves artifacts.

## Files
- setup-firewall.sh - configure firewall
- uninstall-firewall.sh - disable/reset firewall
- firewall_rules.txt - saved ufw status (generated)
- screenshots/ - testing screenshots

## How to run
1. Make executable (already done): chmod +x setup-firewall.sh
2. Run: sudo ./setup-firewall.sh
3. Check: sudo ufw status verbose
4. To remove: sudo ./uninstall-firewall.sh

## Testing
- Pre-firewall scan:
  nmap -Pn -p 1-1000 <kali-ip>
- Post-firewall scan:
  nmap -Pn -p 1-1000 <kali-ip>

- Test a blocked port with netcat:
  On Kali (listening): nc -l 9000
  From another machine: nc <kali-ip> 9000

## Notes
- If you access the machine remotely, ensure SSH (port 22) is allowed or you'll be locked out.
>>>>>>> c49b884 (Initial basic firewall project)

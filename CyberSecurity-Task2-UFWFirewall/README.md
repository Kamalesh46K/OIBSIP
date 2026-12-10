# Task 2 – Basic Firewall Configuration with UFW

## Internship Details
- Program: AICTE Oasis Infobyte Internship Program
- Track: Security Analyst
- Task: Basic Firewall Configuration with UFW
- Platform: Kali Linux
- UFW Version: 0.36.2

## Objective
Configure and verify a host-based firewall using UFW to control incoming and outgoing network traffic.

## Environment
- Kali Linux running in Oracle VirtualBox
- Network mode: NAT
- Firewall: UFW
- Traffic testing: Python HTTP server and Windows host

## Firewall Configuration

| Rule | Action | Purpose |
|---|---|---|
| Default incoming | Deny | Blocks unsolicited incoming connections |
| Default outgoing | Allow | Permits outgoing connections |
| SSH (22/tcp) | Allow | Permits SSH connections |
| HTTP (80/tcp) | Deny | Blocks incoming HTTP connections |
| HTTPS (443/tcp) | Allow | Permits HTTPS connections |
| Custom (8080/tcp) | Allow | Permits TCP traffic on port 8080 |

Corresponding IPv6 rules were also configured.

## Configuration Script

The `ufw_configuration.sh` script automates the firewall configuration.

Run:

```bash
chmod +x ufw_configuration.sh
sudo ./ufw_configuration.sh
```

## Verification

```bash
sudo ufw status verbose
sudo ufw status numbered
sudo nft list chain ip filter ufw-user-input
```

## HTTP Blocking Test

A local Python HTTP server was used to test incoming HTTP traffic on port 80. Traffic was sent from the Windows host through VirtualBox NAT port forwarding.

The nftables output showed:

```text
tcp dport 80 counter packets 35 bytes 1540 drop
```

This confirms that incoming TCP traffic to port 80 was dropped by the firewall.

The Windows host's HTTP request timed out, and no HTTP GET request appeared in the server log.

## Persistence Verification

After restarting the Kali Linux virtual machine, UFW remained active.

Commands:

```bash
uptime -s
sudo ufw status verbose
```

## Screenshots

The `screenshots/` directory contains:

1. Initial UFW installation and status.
2. Configured firewall rules.
3. Firewall enabled and default policies.
4. Firewall persistence after restart.
5. Configuration script execution.
6. HTTP traffic blocking evidence.
7. Final firewall status.

## Conclusion

Successfully installed, configured, and verified UFW on Kali Linux. Incoming traffic was denied by default, selected services were allowed or blocked, and HTTP traffic blocking was verified using firewall packet counters.

## Ethical Considerations

All configuration and traffic testing were performed in a controlled local virtual machine environment. No unauthorized external systems or networks were targeted.

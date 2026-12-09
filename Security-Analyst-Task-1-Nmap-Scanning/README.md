# Task 1: Basic Network Scanning with Nmap

## Objective
Perform basic network scanning using Nmap to identify active hosts, open ports, running services, and available operating-system information.

## Environment
- Operating System: Kali Linux
- Nmap Version: 7.98
- Target: 127.0.0.1 (localhost)
- Scan Scope: Local machine only

## Tools Used
- Nmap
- Python 3 HTTP server
- Kali Linux terminal

## Scan Activities

### 1. Basic TCP Scan
Command: `nmap 127.0.0.1`

Result:
- Host was up.
- 1,000 default TCP ports were scanned.
- All 1,000 scanned ports were closed.
- No open TCP ports were detected.

### 2. Service Version Detection
Command: `nmap -sV 127.0.0.1`

Result:
- Scan completed successfully.
- No open ports were found, so no service versions could be identified.

### 3. Operating System Detection
Command: `sudo nmap -O 127.0.0.1`

Result:
- Host was up.
- Nmap reported that too many fingerprints matched to provide specific OS details.
- OS identification was inconclusive.

### 4. Controlled Local Service Detection Test

A temporary Python HTTP server was started on 127.0.0.1, port 8080.

Server command:
`python3 -m http.server 8080 --bind 127.0.0.1`

Nmap command:
`nmap -sV -p 8080 127.0.0.1`

Observed result:
- Port: 8080/tcp
- State: open
- Service: HTTP
- Detected version: SimpleHTTPServer 0.6
- Runtime reported by Nmap: Python 3.13.12

The temporary server was bound to the loopback interface for local testing.

## Findings and Security Observations

1. The initial scan found no open ports among the 1,000 default TCP ports tested.
2. Service version detection could not identify services during the initial scan because no ports were open.
3. OS detection was inconclusive because Nmap could not determine a sufficiently distinctive fingerprint.
4. The controlled test demonstrated successful open-port and service identification on port 8080.

## Security Considerations

- Disable unnecessary network services.
- Keep exposed services updated.
- Restrict access using appropriate firewall rules.
- Review detected service versions for potential security updates.
- Scan only systems for which permission has been granted.

## Limitations

- The initial scan covered Nmap's default 1,000 TCP ports, not every TCP or UDP port.
- OS detection did not produce a definitive result.
- The HTTP service was a temporary localhost test service, not an externally exposed production service.
- These results do not establish that the entire system is free from vulnerabilities.

## Conclusion

This exercise demonstrated basic TCP port scanning, service version detection, and an OS detection attempt using Nmap. Although the initial scan found no open ports, a controlled local HTTP service demonstrated successful open-port and service identification.

All scans were performed against the user's own localhost environment.

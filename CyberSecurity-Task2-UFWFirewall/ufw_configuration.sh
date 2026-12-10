#!/bin/bash

# UFW Basic Firewall Configuration
# Oasis Infobyte - Security Analyst Internship

set -e

if [ "$EUID" -ne 0 ]; then
    echo "Please run this script with sudo."
    exit 1
fi

if ! command -v ufw >/dev/null 2>&1; then
    echo "UFW is not installed. Install it first."
    exit 1
fi

echo "[1/7] Setting default incoming policy..."
ufw default deny incoming

echo "[2/7] Setting default outgoing policy..."
ufw default allow outgoing

echo "[3/7] Allowing SSH..."
ufw allow 22/tcp

echo "[4/7] Blocking HTTP..."
ufw deny 80/tcp

echo "[5/7] Allowing HTTPS..."
ufw allow 443/tcp

echo "[6/7] Allowing TCP port 8080..."
ufw allow 8080/tcp

echo "[7/7] Enabling firewall..."
ufw --force enable

echo "Firewall configuration completed."
ufw status verbose

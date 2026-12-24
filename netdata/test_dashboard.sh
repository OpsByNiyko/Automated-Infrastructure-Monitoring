#!/bin/bash

set -euo pipefail

# Resolve project directory.
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Define Ansible directory.
ANSIBLE_DIR="$PROJECT_ROOT/ansible"

echo "NETDATA DASHBOARD TEST"

# Check Ansible availability.
if ! command -v ansible &> /dev/null; then
    echo "[ERROR] Ansible is not installed."
    exit 1
fi

cd "$ANSIBLE_DIR"

echo "[INFO] Checking Netdata API availability..."

# Test the Netdata API from the EC2 instance.
ansible monitoring \
    -m ansible.builtin.uri \
    -a "url=http://127.0.0.1:19999/api/v1/info method=GET status_code=200"

echo "[SUCCESS] Netdata API is responding."
echo "[SUCCESS] Dashboard service is operational."

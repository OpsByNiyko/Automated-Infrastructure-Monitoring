#!/bin/bash

set -euo pipefail

# Resolve project directory.
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Define Ansible directory.
ANSIBLE_DIR="$PROJECT_ROOT/ansible"

# Define cleanup playbook.
PLAYBOOK="$ANSIBLE_DIR/playbooks/cleanup.yml"

echo "NETDATA CLEANUP"

# Check Ansible availability.
if ! command -v ansible-playbook &> /dev/null; then
    echo "[ERROR] Ansible is not installed."
    exit 1
fi

# Verify cleanup playbook exists.
if [[ ! -f "$PLAYBOOK" ]]; then
    echo "[ERROR] Cleanup playbook not found."
    exit 1
fi

echo "[INFO] Starting Netdata cleanup..."

cd "$ANSIBLE_DIR"

ansible-playbook playbooks/cleanup.yml "$@"

echo "[SUCCESS] Netdata cleanup completed."

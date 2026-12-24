#!/bin/bash

set -euo pipefail

# Resolve project directory.
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Define Ansible directory.
ANSIBLE_DIR="$PROJECT_ROOT/ansible"

# Define installation playbook.
PLAYBOOK="$ANSIBLE_DIR/playbooks/setup.yml"

echo "Netdata Installation..."

# Check Ansible availability.
if ! command -v ansible-playbook &> /dev/null; then
    echo "[ERROR] Ansible is not installed."
    exit 1
fi

# Verify playbook exists.
if [[ ! -f "$PLAYBOOK" ]]; then
    echo "[ERROR] Installation playbook not found."
    exit 1
fi

# Execute Ansible installation.
echo "[INFO] Starting Netdata installation..."

cd "$ANSIBLE_DIR"

ansible-playbook playbooks/setup.yml "$@"

echo "[Success] Netdata Installation Complete."

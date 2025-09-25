#!/bin/bash
echo "Testing Ansible connectivity..."

# Test ping to all hosts
ansible all -m ping

# Test system info
ansible all -m setup -a "filter=ansible_distribution*"

# Test disk space
ansible all -m shell -a "df -h"

echo "Connection test completed!"

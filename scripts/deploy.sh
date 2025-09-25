#!/bin/bash
echo "Starting Ansible deployment..."

# Check Ansible syntax
echo "Checking playbook syntax..."
ansible-playbook --syntax-check playbooks/site.yml

# Run the main playbook
echo "Running main playbook..."
ansible-playbook playbooks/site.yml

# Run monitoring setup
echo "Setting up monitoring..."
ansible-playbook playbooks/monitor.yml

echo "Deployment completed!"

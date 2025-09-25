#!/bin/bash
BACKUP_DIR="backups/$(date +%Y%m%d_%H%M%S)"
mkdir -p "$BACKUP_DIR"

echo "Backing up configurations to $BACKUP_DIR..."

# Backup Nginx configs
ansible webservers -m fetch -a "src=/etc/nginx/sites-available/default dest=$BACKUP_DIR/nginx-{{ inventory_hostname }}.conf"

# Backup PostgreSQL configs
ansible databases -m fetch -a "src=/etc/postgresql/16/main/postgresql.conf dest=$BACKUP_DIR/postgresql-{{ inventory_hostname }}.conf"

echo "Backup completed in $BACKUP_DIR"

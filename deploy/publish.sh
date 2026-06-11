#!/bin/bash

# SOCAI Clipper Landing - Quick Publish Script
# Port: 3009

set -e

echo "=== SOCAI Clipper Landing Quick Publish (Port 3009) ==="

# Pull latest changes
echo "Pulling latest changes from GitHub..."
cd ~/socai-clipper
git pull origin main || git pull origin master

# Sync files to web root
echo "Syncing files to /var/www/socai-clipper..."
sudo rsync -av --delete \
    --exclude='.git' \
    --exclude='.gitignore' \
    --exclude='deploy' \
    ~/socai-clipper/ /var/www/socai-clipper/

# Set proper permissions
sudo chown -R www-data:www-data /var/www/socai-clipper
sudo chmod -R 755 /var/www/socai-clipper

# Reload Nginx
echo "Reloading Nginx..."
sudo systemctl reload nginx

echo ""
echo "=== SOCAI Clipper Landing published successfully! ==="
echo "Preview URL: http://$(hostname -I | awk '{print $1}'):3009/"

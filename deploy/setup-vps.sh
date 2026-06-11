#!/bin/bash

# SOCAI Clipper Landing - VPS Setup Script
# Port: 3009

set -e

echo "=== SOCAI Clipper Landing VPS Setup (Port 3009) ==="

# Install Nginx if not installed
if ! command -v nginx &> /dev/null; then
    echo "Installing Nginx..."
    sudo apt-get update -qq
    sudo apt-get install -y nginx
else
    echo "Nginx already installed"
fi

# Create web root directory
echo "Setting up /var/www/socai-clipper..."
sudo mkdir -p /var/www/socai-clipper

# Copy files to web root
echo "Copying files to /var/www/socai-clipper..."
sudo cp -r ~/socai-clipper/* /var/www/socai-clipper/
sudo cp -r ~/socai-clipper/.* /var/www/socai-clipper/ 2>/dev/null || true

# Set proper permissions
sudo chown -R www-data:www-data /var/www/socai-clipper
sudo chmod -R 755 /var/www/socai-clipper

# Install Nginx config
echo "Installing Nginx configuration..."
sudo cp ~/socai-clipper/deploy/nginx-socai.conf /etc/nginx/sites-available/socai-clipper

# Create symlink if not exists
if [ ! -L /etc/nginx/sites-enabled/socai-clipper ]; then
    sudo ln -s /etc/nginx/sites-available/socai-clipper /etc/nginx/sites-enabled/socai-clipper
fi

# Test Nginx configuration
echo "Testing Nginx configuration..."
sudo nginx -t

# Reload Nginx
echo "Reloading Nginx..."
sudo systemctl reload nginx

echo ""
echo "=== SOCAI Clipper Landing setup complete! ==="
echo "Preview URL: http://$(hostname -I | awk '{print $1}'):3009/"
echo ""
echo "To update later, run: bash ~/socai-clipper/deploy/publish.sh"

#!/bin/bash

# Script to install and configure a LAMP stack on Ubuntu

echo "Starting LAMP stack installation..."

# Update package lists
echo "Updating package lists..."
sudo apt update -y

# Install Apache2
echo "Installing Apache2..."
sudo apt install apache2 -y

# Enable and start Apache2 service
echo "Enabling and starting Apache2 service..."
sudo systemctl enable apache2
sudo systemctl start apache2

# Install MySQL Server (MariaDB)
echo "Installing MariaDB Server..."
sudo apt install mariadb-server -y

# Secure MySQL installation (optional, but highly recommended)
# This will prompt for root password and other security settings
echo "Securing MariaDB installation (you will be prompted for details)..."
sudo mysql_secure_installation

# Install PHP and common extensions
echo "Installing PHP and common extensions..."
sudo apt install php libapache2-mod-php php-mysql php-cli php-gd php-curl php-mbstring php-xml php-zip -y

# Restart Apache to load PHP module
echo "Restarting Apache to load PHP module..."
sudo systemctl restart apache2

# Optional: Create a test PHP info file
echo "Creating a test PHP info file at /var/www/html/info.php..."
echo "<?php phpinfo(); ?>" | sudo tee /var/www/html/info.php

echo "LAMP stack installation complete!"
echo "You can now access your web server at your server's IP address."
echo "To verify PHP installation, visit http://your_server_ip/info.php"
echo "Remember to remove info.php in a production environment."

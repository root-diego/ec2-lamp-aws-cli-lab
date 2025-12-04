#!/bin/bash
# This script is used as EC2 User Data to install a LAMP stack on Amazon Linux 2023.
# User data scripts run as the root user by default.

# Update the system
yum update -y

# Install Apache, MariaDB, PHP, and required extensions
# Amazon Linux 2023 uses yum/dnf
yum install -y httpd php php-mysqlnd mariadb105-server

# Start and enable the Apache web server
systemctl enable httpd
systemctl start httpd

# Start and enable the MariaDB server
systemctl enable mariadb
systemctl start mariadb

# (Optional) Run the security installation script for MariaDB
# This is interactive and usually requires manual input, so it's commented out for
# automated user data. Consider using a custom AMI or a configuration management
# tool for a secure, automated database setup.
# mysql_secure_installation

# Set appropriate permissions for the web directory
usermod -a -G apache ec2-user
chown -R ec2-user:apache /var/www
chmod 2775 /var/www
find /var/www -type d -exec chmod 2775 {} \;
find /var/www -type f -exec chmod 0664 {} \;

# Create a sample PHP file to verify the installation
echo "<?php phpinfo(); ?>" > /var/www/html/phpinfo.php

# Create a simple index.html file
echo "<h1>Hello from your EC2 LAMP instance!</h1>" > /var/www/html/index.html


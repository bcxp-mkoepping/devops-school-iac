#!/bin/bash
# Runs once as root on the first boot of the instance (Amazon Linux 2023)
dnf install -y httpd
systemctl enable --now httpd

echo "<html><body>My EC2 instance</body></html>" > /var/www/html/index.html

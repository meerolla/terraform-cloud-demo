#!/bin/bash
yum update -y
yum install -y httpd
INSTANCE_ID=$(curl -s http://169.254.169.254/latest/meta-data/instance-id)

echo "<h1>Hello from Terraform Demo</h1>" > /var/www/html/index.html
echo "<p>Instance: $INSTANCE_ID</p>" >> /var/www/html/index.html

systemctl start httpd
systemctl enable httpd
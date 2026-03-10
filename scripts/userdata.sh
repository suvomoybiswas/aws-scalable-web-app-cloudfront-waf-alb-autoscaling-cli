#!/bin/bash
yum update -y

# install web server
yum install -y httpd
systemctl start httpd
systemctl enable httpd

echo "<h1>Auto Scaling Web Server $(hostname)</h1>" > /var/www/html/index.html

# ensure SSM agent is installed and running
yum install -y amazon-ssm-agent
systemctl enable amazon-ssm-agent
systemctl start amazon-ssm-agent
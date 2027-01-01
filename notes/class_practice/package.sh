#!/bin/bash

###########################

#Author: Shalini Thomas
#Date: Jan 01, 2027
#Version: v2
###########################

set -x #debug mode
#echo "This is to install the httpd package"

yum install httpd -y

#echo "start and enable httpd service"
systemctl enable httpd
systemctl start httpd

echo "Adding the content in the web server (using overriding)"

echo "Hello everyone"> /var/www/html/index.html
#echo "restarting service"
systemctl restart httpd

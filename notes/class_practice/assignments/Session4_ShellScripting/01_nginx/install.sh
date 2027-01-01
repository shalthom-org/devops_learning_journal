#!/bin/bash

###########################

#Author: Shalini Thomas
#Date: Jan 01, 2027
#Version: v1
###########################

set -x #debug mode
#echo "This is to install the nginx webserver"

yum install nginx -y
systemctl enable nginx
systemctl start nginx

echo "Hello world  nginx"> /usr/share/nginx/html/index.html
systemctl restart nginx

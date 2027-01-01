#!/bin/bash

###########################

#Author: Shalini Thomas
#Date: Jan 01, 2027
#Version: v1
###########################

set -ex #debug mode and stops at first failure
#echo "This is to install docker"

yum install docker -y
systemctl enable docker
systemctl start docker
docker --version
docker run hello-world

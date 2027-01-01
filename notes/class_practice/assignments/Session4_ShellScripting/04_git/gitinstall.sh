#!/bin/bash

###########################

#Author: Shalini Thomas
#Date: Jan 01, 2027
#Version: v2
###########################

set -ex #debug mode and stops at first failure
#echo "This is to install git"

yum install git -y
git --version

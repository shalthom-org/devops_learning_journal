#!/bin/bash

echo "1. Install docker"
echo "2. Start docker"
echo "3. Enable docker"
echo "4. Restart docker"
echo "5. Check status of docker"
echo "6. Stop docker"

read -p "Enter your choice" choice

case $choice in
        1) yum install docker -y
                echo "We are installing the docker package"
                ;;
        2) systemctl start docker
                echo "docker has started"
                ;;
        3) systemctl enable docker
                echo "docker has been enabled"
                ;;
        4) systemctl restart docker
                echo "restarting docker"
                ;;
        5) systemctl status docker
                echo "docker status is"
                ;;
        6) systemctl stop docker
                echo "docker stopping"
                ;;
        *) echo "Please select a valid choice" ;;
esac

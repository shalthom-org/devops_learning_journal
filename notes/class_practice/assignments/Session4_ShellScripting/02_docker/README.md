# Task 2: Install Docker on Amazon Linux 2023

## Goal

Write a shell script that installs Docker, starts it, enables it at boot and runs a test container.

## How to run

1. Launch an EC2 instance with Amazon Linux 2023.
2. Save [installdocker.sh](installdocker.sh) on the instance.
3. Switch to root with `sudo su -` and run `bash installdocker.sh`.

## Output

![Docker hello world output](docker_hello_world.png)

## What I learned

* A running service does not prove that containers work. `docker run hello-world` does.
* Docker pulls an image from Docker Hub when it is not on the machine.
* `set -x` prints commands. `set -e` stops the script when a command fails.

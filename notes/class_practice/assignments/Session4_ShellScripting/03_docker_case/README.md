# Task 3: Docker menu script with case

## Goal

Write a shell script that shows a menu to install, start, enable, restart, check and stop Docker, using a `case` statement.

## How to run

1. Launch an EC2 instance with Amazon Linux 2023.
2. Save [dockercase.sh](dockercase.sh) on the instance.
3. Switch to root with `sudo su -` and run `bash dockercase.sh`.
4. Enter a number from the menu.

## Output

![Docker case statement output](docker_case_statement.png)

## What I learned

* `read -p` asks for input and `case` runs the matching option.
* `*)` handles any input that is not in the menu.
* Stopping only `docker` leaves `docker.socket` active, so Docker can start again.

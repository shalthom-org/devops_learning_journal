# Task 4: Install Git

## Goal

Write a shell script that installs Git on Amazon Linux 2023 and confirms the version.

## How to run

1. Launch an EC2 instance with Amazon Linux 2023.
2. Save [gitinstall.sh](gitinstall.sh) on the instance.
3. Switch to root with `sudo su -`.
4. Run `chmod 744 gitinstall.sh` and then `./gitinstall.sh`.

## Output

![Git install output](git_install.png)

## What broke

| Problem | Cause | Fix |
|---|---|---|
| `Failed to enable unit: Unit file git.service does not exist.` | Git is a command line tool, not a service | Removed `systemctl enable git` and `systemctl start git` |

## What I learned

* Only services need `systemctl enable` and `systemctl start`.
* `set -e` stops the script at the first failed command.
* `set -x` prints each command before it runs.
* `git --version` confirms the install.

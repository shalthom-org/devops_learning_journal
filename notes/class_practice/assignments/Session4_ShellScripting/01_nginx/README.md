# Task 1: nginx Hello World on Amazon Linux 2023

## Goal

Write a shell script that installs nginx, starts it, enables it at boot and serves a Hello World page.

## How to run

1. Launch an EC2 instance with Amazon Linux 2023.
2. In the security group, allow HTTP on port 80.
3. Connect to the instance and switch to root with `sudo -i`.
4. Save [install.sh](install.sh) on the instance and run `bash install.sh`.
5. Open `http://<instance public IP>`.

## Output

![nginx Hello World page](nginx_hello_world.png)

## What broke

I found these while running the script by hand on an instance that already ran Apache (httpd).

| Problem | Cause | Fix |
|---|---|---|
| `No match for argument: ngnix` | Typo in the package name | Changed it to `nginx` |
| nginx failed with `bind() to 0.0.0.0:80 failed (98: Address already in use)` | httpd was still using port 80 | Stopped and disabled httpd |
| Browser showed the nginx welcome page | The page was not in the folder nginx serves | Ran `grep -w root /etc/nginx/nginx.conf`, which showed the folder `/usr/share/nginx/html` |
| `/usr/share/nginx/html: Is a directory` | The script wrote to the folder, not to a file | Wrote to `/usr/share/nginx/html/index.html` |

## What I learned

* Only one program can listen on port 80 at a time.
* `systemctl status` shows recent log lines that explain why a service failed, and `ss -ltnp` shows which program holds a port.
* `stop` and `disable` are different: one acts now, the other at boot.
* `set -x` prints commands. `set -e` stops the script when a command fails.

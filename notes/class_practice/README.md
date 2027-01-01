# Class practice: shell scripts on Amazon Linux 2023

## Goal

| Script | What it does |
|---|---|
| file.sh | Prints a message, creates the directory dir1 and the files file1, file2 and file3, then removes any wrongly named `file1,` and `file2,` |
| package.sh | Installs Apache (httpd), enables and starts it, and serves a Hello everyone page |

## How to run

You need an EC2 instance running Amazon Linux 2023, with port 80 (HTTP) open to view the page.

Run as root:

```bash
chmod 744 file.sh package.sh
./file.sh
./package.sh
```

Then open `http://<instance public IP>` in a browser.

## Output

![Apache page showing Hello everyone](httpd_hello_everyone.png)

## What broke

| Problem | Cause | Fix |
|---|---|---|
| `./file.sh: Permission denied` | The new file had no execute permission | `chmod 744 file.sh` |
| Files were named `file1,` and `file2,` | Shell arguments are separated by spaces, so the commas became part of the names | Removed the commas from `touch` and deleted the wrong files with `rm -rf file1, file2,` |
| Page showed Hello everyone twice after a second run | `>>` appends to the file | Used `>`, which overwrites it |
| `mkdir: cannot create directory 'dir1': File exists` | dir1 was left over from an earlier run | Open. `mkdir -p` would allow reruns |

## What I learned

* A script needs execute permission before `./script.sh` works.
* `>` overwrites a file and `>>` appends to it.
* `set -x` prints each command as it runs, but does not show redirections or stop on errors.
* Running `yum install` again is safe when the package is already installed.

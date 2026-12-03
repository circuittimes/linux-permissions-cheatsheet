# linux-permissions-cheatsheet

A one-page reference for `chmod` modes, with a script that prints the result of every change so you can check it on your own machine.

Full guide with `chown`, `umask`, recursive changes and common errors: [How to change file permissions in Linux](https://circuittimes.com/cloud-dev/how-to-change-file-permissions-in-linux/).

## How to read a mode

Three digits, one each for the owner, the group and everyone else. Each digit is a sum of read (4), write (2) and execute (1).

| Mode | Symbolic | Typical use |
|---|---|---|
| 600 | `-rw-------` | Private files such as SSH keys |
| 640 | `-rw-r-----` | Config files a service group may read |
| 644 | `-rw-r--r--` | Ordinary files |
| 664 | `-rw-rw-r--` | Files a team group edits |
| 700 | `-rwx------` | Private scripts and directories |
| 750 | `-rwxr-x---` | Directories shared with one group |
| 755 | `-rwxr-xr-x` | Programs and most directories |

## Symbolic changes

| Command | Effect |
|---|---|
| `chmod u+x file` | Adds execute for the owner only |
| `chmod go-rwx file` | Removes all access for group and others |
| `chmod a+r file` | Adds read for everyone |

Symbolic changes touch only what you name and leave the other bits alone.

## Special bits on directories

| Mode | Symbolic | Meaning |
|---|---|---|
| 2775 | `drwxrwsr-x` | setgid: new files inherit the directory's group |
| 1777 | `drwxrwxrwt` | Sticky bit: users can delete only their own files, as in `/tmp` |

One thing the script shows: on a directory, a numeric `chmod` does not clear a setgid bit that is already set. Running `chmod 1777` after `chmod 2775` leaves `3777 drwxrwsrwt`. GNU chmod keeps a directory's setuid and setgid bits unless you clear them explicitly, for example with `chmod g-s`.

## Run the demo

```bash
chmod +x demo.sh
./demo.sh
```

Output from GNU coreutils 9.4 on Linux:

```
# new file with umask 022
644 -rw-r--r-- notes.txt
600 -rw------- notes.txt
640 -rw-r----- notes.txt
644 -rw-r--r-- notes.txt
664 -rw-rw-r-- notes.txt
700 -rwx------ notes.txt
750 -rwxr-x--- notes.txt
755 -rwxr-xr-x notes.txt
# symbolic changes
744 -rwxr--r-- deploy.sh
700 -rwx------ deploy.sh
744 -rwxr--r-- deploy.sh
# directories
755 drwxr-xr-x site
2775 drwxrwsr-x shared
3777 drwxrwsrwt shared
```

The script works in a temporary directory and removes it when it exits. It uses GNU `stat -c`, so it will not run unchanged on macOS or BSD. ShellCheck reports no warnings.

## Avoid 777

`chmod 777` gives every account on the system write access. Work out which user or group needs access and grant only that.

## License

MIT. See `LICENSE`.

More from Circuit Times: [Linux commands reference](https://circuittimes.com/cloud-dev/linux-commands/) and [Bash scripting tutorial and best practices](https://circuittimes.com/cloud-dev/bash-scripting/).

# Project Notes: Linux and Command Line Mastery

This project was completed on **macOS (MacBook Air, zsh)**. macOS is a Unix system, so most commands match Linux, but a few Linux-only tools have different macOS equivalents. Both are noted in each section. Raw output for every section is saved in `../artifacts/`, and screenshots are in `../screenshots/`.

| Linux command | macOS equivalent I used | Why |
|---------------|------------------------|-----|
| `apt install` | `sudo port install` (MacPorts) | Homebrew refused to install on my Intel Mac |
| `ip addr` | `ifconfig` | `ip` is not on macOS |
| `ss -tuln` | `netstat -an` and `lsof -nP -iTCP -sTCP:LISTEN` | `ss` is not on macOS |
| `free -m` | `vm_stat` and `sysctl hw.memsize` | `free` is not on macOS |
| `top -b -n 1` | `top -l 1` | different flags |
| `chown root:root` | `chown root:wheel` | the macOS admin group is `wheel` |

---

## 1. Package Installation and Tools

**Goal:** install extra tools and confirm they are installed.

```bash
port version                       # confirm MacPorts is installed
sudo port install tree htop       # install packages (Linux: sudo apt install tree htop)
which tree htop                # shows the path of each installed program
port installed tree htop            # confirms the packages and versions
```

**Concepts**
- A package manager downloads, installs and updates software. MacPorts does this on my Mac (Homebrew does not support Intel Macs); `apt` does it on Debian/Ubuntu (`sudo apt update` then `sudo apt install`).
- `tree` shows directories as a tree. `htop` is an interactive process viewer.
- `which` prints where a program lives, proving it is installed and on the PATH.

**Troubleshooting**
- Homebrew refused to install with "Homebrew on macOS is only supported on Apple Silicon processors!" My Mac is Intel (x86_64, macOS 12), so I installed MacPorts instead.
- `command not found` after install means check the spelling, or run `which <tool>`.
- On Linux, `E: Could not get lock` means another apt process is running. Wait and retry.

**Evidence:** `artifacts/01_packages.txt`, `screenshots/01_packages.png`

---

## 2. Directory Navigation and File System

**Goal:** move around the file system and understand standard directories.

```bash
pwd                          # print working directory (where am I?)
cd /etc                      # absolute path: starts from /
cd ../js                     # relative path: relative to the current folder
mkdir -p projects/web/css projects/web/js   # -p creates nested folders in one go
tree -L 3 ~/linux-lab        # show the structure 3 levels deep
```

**Absolute vs relative paths**
- Absolute paths start with `/` and work from anywhere (`/var/log`).
- Relative paths depend on the current location (`../js`, `./notes.txt`). `.` is the current directory and `..` is the parent.

**Standard directories**

| Directory | Purpose |
|-----------|---------|
| `/` | root of the whole file system |
| `/etc` | system configuration files |
| `/var` | variable data such as logs (`/var/log`) |
| `/tmp` | temporary files, cleared on reboot |
| `/home` (Linux) or `/Users` (macOS) | users' personal folders |
| `/usr/bin` | most user programs |

**Troubleshooting:** `No such file or directory` usually means a typo or a wrong relative path. I got this error when I was not inside the project folder. I fixed it with `pwd`, `ls` and `cd`.

**Evidence:** `artifacts/02_navigation.txt`, `screenshots/02_navigation.png`

---

## 3. File and Directory Management

```bash
touch notes.txt              # create an empty file
cp fruits.txt backup.txt     # copy
mv old.txt archive.txt       # rename (or move to another folder)
rm archive.txt               # delete a file
rm -i file                   # ask before deleting
rm -r folder                 # delete a folder and its contents
cat file                     # print the whole file
less file                    # scroll through a file (q to quit)
head -n 2 fruits.txt         # first 2 lines
tail -n 2 fruits.txt         # last 2 lines
find ~/linux-lab -name '*.txt'   # search by file name
grep 'apple' fruits.txt          # search inside files
```

**Concepts**
- `rm` is permanent: there is no recycle bin. `rm -i` is a safety net and `rm -r` is dangerous, so I double-checked paths first.
- `mv` is used for both moving and renaming, because renaming is just moving to a new name.
- `find` searches file names; `grep` searches file contents.

**Troubleshooting:** `rm: x: is a directory` means use `rm -r`. `Permission denied` means check ownership with `ls -l`.

**Evidence:** `artifacts/03_files.txt`

---

## 4. Permissions and Ownership

```bash
ls -l secret.txt                      # -rw-r--r--  1 mac  staff ...
chmod 600 secret.txt                  # owner read/write only
chmod 755 script.sh                   # owner rwx, others r-x (executable)
sudo chown root:wheel secret.txt      # change owner and group (Linux: root:root)
sudo chown $USER secret.txt           # give ownership back to me
whoami; id                            # who am I and which groups I belong to
```

**Reading `-rw-r--r--`**
- First character: file type (`-` file, `d` directory).
- Next three: owner permissions, then group, then others.
- `r`=4, `w`=2, `x`=1. So `rw-`=6, `r-x`=5, `rwx`=7. `chmod 640` means owner 6, group 4, others 0.

**What I observed**
- `chmod 600` changed `-rw-r--r--` to `-rw-------`, so only I can read or write the file.
- After `sudo chown root:wheel` and then `sudo chown $USER`, the owner went back to me but the group stayed `wheel`. `chown user` changes only the owner; `chown user:group` changes both.
- `sudo` asked for my password, and nothing showed on screen while typing. That is normal.

**Troubleshooting:** `Permission denied` when running a script means run `chmod +x script.sh`. `Operation not permitted` on `chown` means use `sudo`.

**Evidence:** `artifacts/04_permissions.txt`

---

## 5. Process and System Monitoring

```bash
ps aux | head -n 8       # snapshot of running processes
top -l 1 | head -n 12    # system summary, run once (Linux: top -b -n 1)
df -h                    # disk usage, human-readable
vm_stat                  # memory statistics (Linux: free -m)
sysctl hw.memsize        # total RAM in bytes
uptime                   # how long running + load average
sleep 60 &               # start a background process
ps -p <PID>              # check it is running
kill <PID>               # stop it
```

**How to read the output**
- `ps aux`: columns include USER, PID, %CPU, %MEM and COMMAND.
- `df -h`: `Capacity` (or `Use%` on Linux) near 100% means the disk is almost full.
- `vm_stat`: counts memory pages; free and inactive pages show memory available.
- `uptime`: three load averages (1, 5, 15 minutes). Values above the number of CPU cores mean the system is busy.
- `sleep 60 &` printed a PID; `kill` stopped it, and I confirmed with `ps -p`.

**Troubleshooting:** if `kill` does not stop a process, use `kill -9 <PID>` as a last resort.

**Evidence:** `artifacts/05_monitoring.txt`

---

## 6. Networking Basics

```bash
ping -c 3 8.8.8.8                          # test connectivity (3 packets)
ifconfig | head -n 15                      # network interfaces and IPs (Linux: ip addr)
netstat -an | grep LISTEN | head -n 10     # listening ports (Linux: ss -tuln)
lsof -nP -iTCP -sTCP:LISTEN | head -n 10   # which program listens on which port
```

**Concepts:** `0% packet loss` from `ping` means the connection works. `ifconfig` shows my IP address (`inet 192.168.x.x`). The listening-ports commands show which services accept connections.

**Troubleshooting:** `Network is unreachable` means check the Wi-Fi connection. If `ping` of a domain name fails but an IP address works, the problem is DNS.

**Evidence:** `artifacts/06_networking.txt`

---

## 7. Pipes and Redirection

```bash
ls -l > ls_output.txt          # > overwrites the file
echo "more" >> ls_output.txt   # >> appends to the file
ls /nonexistent 2> errors.txt  # 2> redirects errors only
sort fruits.txt | uniq > unique_fruits.txt
sort fruits.txt | uniq -c | sort -nr    # count duplicates, most common first
cat /etc/passwd | awk -F: '{print $1}' | sort | head -n 5
```

**Concepts**
- Every program has standard output (1) and standard error (2). `>` captures output and `2>` captures errors.
- A pipe `|` sends the output of one command as the input of the next.
- `uniq` only removes **adjacent** duplicates, so I ran `sort` first. The result was `apple banana cherry mango`, and the count showed 2 apple, 2 banana, 1 cherry, 1 mango.

**Observation:** on macOS, `/etc/passwd` starts with comment lines (`#`), so my `awk | sort | head` output showed `#` lines instead of usernames. On Linux it lists accounts such as `root` and `daemon`.

**Evidence:** `artifacts/07_redirection.txt`, `artifacts/unique_fruits.txt`

---

## 8. Shell Scripting

Script: `scripts/setup_project.sh`

```bash
chmod +x scripts/setup_project.sh
./scripts/setup_project.sh ~/demo src docs tests
```

**What it demonstrates**
- **Variables:** `BASE_DIR` and `LOG_FILE`, with defaults via `${1:-default}`.
- **Conditionals:** `if [ -d "$dir" ]` skips folders that already exist.
- **Loops:** `for folder in "${FOLDERS[@]}"` creates each folder.
- **Function:** `log()` prints a message and writes it to a log file.
- **Executable:** `chmod +x`, plus a shebang `#!/usr/bin/env bash` on line 1.

**Troubleshooting**
- `Permission denied`: I forgot `chmod +x`.
- `bad interpreter` or `^M`: Windows line endings; fix with `sed -i '' 's/\r$//' script.sh` on macOS.
- Spaces around `=` in a variable assignment cause errors (`VAR=value`, not `VAR = value`).

**Evidence:** `artifacts/08_setup_script_output.txt`

---

## Overall Observations and Troubleshooting Log

- I did this project on a Mac, so I learned the Linux commands and their macOS equivalents (`port`, `ifconfig`, `vm_stat`).
- My first zip was missing the Mac script. I created it in the terminal with `cat > file << 'EOF'` and made it executable with `chmod +x`.
- I got `No such file or directory` because I was not inside the project folder. `pwd`, `ls` and `cd` fixed it.
- `sudo` showed no characters while I typed my password, which is normal security behaviour.
- `uniq` only worked after `sort`, because it compares neighbouring lines.
- Running scripts needs the execute permission. This made the `rwx` permission model clear to me.
- Homebrew would not install on my Intel Mac. I installed Apple's command line tools and MacPorts 2.12.7, then installed tree and htop with `sudo port install`.

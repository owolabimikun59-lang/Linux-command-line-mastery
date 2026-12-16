# Linux and Command Line Mastery

A hands-on DevOps project practising the Linux command line: file management, navigation, system monitoring, permissions, networking, pipes and shell scripting.

## Project Overview

The goal is to move from casual terminal use to confident, fast command-line work, the foundation for cloud systems, containers and CI/CD pipelines. Every task was run in a terminal. The output was saved in `artifacts/`, and screenshots are in `screenshots/`. A detailed explanation of each task is in [`docs/notes.md`](docs/notes.md).

## Repository Structure

```
linux-command-line-mastery/
├── README.md              <- this file
├── docs/
│   └── notes.md           <- command explanations, observations, troubleshooting
├── scripts/
│   ├── run_all_tasks.sh   <- runs every task and saves output to artifacts/
│   └── setup_project.sh   <- reusable script: variables, conditionals, loops
├── screenshots/           <- terminal screenshots for each task
└── artifacts/             <- real command outputs, sample files, logs
```

## How to Reproduce

```bash
git clone https://github.com/<your-username>/linux-command-line-mastery.git
cd linux-command-line-mastery
chmod +x scripts/*.sh
./scripts/run_all_tasks.sh                      # runs tasks 1-7, saves output in artifacts/
./scripts/setup_project.sh ~/demo src docs tests  # task 8: scripting demo
```

## Command List

| Area | Commands |
|------|----------|
| Package installation | `apt update`, `apt install`, `dpkg -l`, `which` |
| Navigation | `pwd`, `cd`, `ls`, `mkdir -p`, `tree` |
| File management | `touch`, `cp`, `mv`, `rm`, `rm -i`, `rm -r`, `cat`, `less`, `head`, `tail`, `find`, `grep` |
| Permissions and ownership | `chmod`, `chown`, `sudo`, `whoami`, `id`, `ls -l` |
| Process and system monitoring | `ps aux`, `top`, `htop`, `df -h`, `free -m`, `uptime`, `kill` |
| Networking | `ping`, `ip addr`, `netstat`, `ss` |
| Pipes and redirection | `>`, `>>`, `2>`, `\|`, `grep`, `awk`, `sort`, `uniq` |
| Shell scripting | variables, `if`, `for`, functions, `chmod +x` |

## Completion Checklist

- [x] Package installation and tools (`artifacts/01_packages.txt`)
- [x] Directory navigation (`artifacts/02_navigation.txt`)
- [x] File and directory management (`artifacts/03_files.txt`)
- [x] Permissions and ownership (`artifacts/04_permissions.txt`)
- [x] Process and system monitoring (`artifacts/05_monitoring.txt`)
- [x] Networking basics (`artifacts/06_networking.txt`)
- [x] Pipes and redirection (`artifacts/07_redirection.txt`, `unique_fruits.txt`)
- [x] Shell scripting (`scripts/setup_project.sh`, `artifacts/08_setup_script_output.txt`)
- [x] Documentation in `docs/notes.md`
- [x] Screenshots in `screenshots/`
- [x] Work hosted on GitHub with regular commits

## Final Learning Summary


In this project, I practised the Linux command line on a Mac, it taught me that macOS and Linux share most commands but differ in some tools. I built and removed files and folders with `touch`, `cp`, `mv`, `rm` and `rm -r`, and searched them with `find` and `grep`. I learned that the Linux file system is a single tree starting at `/`, and that each top-level directory has a purpose (`/etc` for config, `/var` for logs and changing data, `/tmp` for temporary files). I now understand how permissions (`rwx` for user, group, other) protect files and how `chmod` and `chown` change them. Combining small commands with pipes (`sort | uniq -c | sort -nr`) showed me how powerful one-liners can be. Finally, writing a Bash script with variables, an `if` check and a `for` loop showed how repetitive tasks get automated, which is the core idea behind DevOps pipelines. The hardest parts were the real problems. Homebrew refused to install on my Intel Mac, so I installed Apple's command line tools and MacPorts, then installed `tree` and `htop`. One script step failed with "No such file or directory" because each command ran in its own subshell, so I regrouped the commands. These problems taught me to read error messages, check where I am with `pwd`, and fix things step by step, which is the habit DevOps work needs.

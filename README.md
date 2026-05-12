# Simple-bash-automation

A collection of simple Linux Bash automation scripts for system maintenance and productivity.

## Scripts Included

### 1. Log Cleanup Script
Automatically removes:
- `.log` files older than 7 days
- compressed log files older than 14 days

Directories cleaned:
- `/var/log`
- `$HOME/.cache`

Run:


./clean_logs.sh




### 2. Backup Script

Backs up important folders into a dated backup directory.

Folders included:

* Documents
* Desktop
* projects

Run:

./backup.sh


Backup location:

$HOME/backups/



### 3. System Update Script

Automates Ubuntu package maintenance.

Features:

* Updates package lists
* Upgrades packages
* Removes unused packages
* Cleans package cache

Run:

./update.sh


## Setup

Clone the repository:

git https://github.com/Victor-MGB/Simple-bash-automation.git
cd Simple-bash-automation

Make scripts executable:

chmod +x *.sh

Run scripts:

./script_name.sh


## Technologies Used

* Bash
* Linux
* Ubuntu


## Learning Goals

This project helped me practice:

* Bash scripting
* Linux automation
* File handling
* System maintenance
* Basic DevOps scripting


## Author

Built by Victor


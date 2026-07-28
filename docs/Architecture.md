# Architecture

## Overview

The Automatic Backup Utility is a modular Bash application that automates directory backups, cleanup, logging, optional SSH uploads, and scheduled execution using Cron.

---

## Folder Structure

```
automatic-backup-utility/
│
├── config/
├── scripts/
├── logs/
├── backups/
├── cron/
├── tests/
└── docs/
```

---

## Workflow

```
User

 │

 ▼

backup.sh

 │

 ├────────── Load Configuration

 │

 ├────────── Validate Source Directory

 │

 ├────────── Compress Files

 │

 ├────────── Save Backup

 │

 ├────────── Log Status

 │

 ├────────── Cleanup Old Backups

 │

 ├────────── SSH Upload (Optional)

 │

 ▼

Completed
```

---

## Modules

### backup.sh

Main controller.

---

### cleanup.sh

Deletes backups older than retention period.

---

### restore.sh

Restores compressed backups.

---

### ssh_backup.sh

Uploads backups to remote server.

---

### logger.sh

Handles logging.

---

### utils.sh

Contains reusable helper functions.

---

## Technologies

- Bash
- Cron
- SSH
- SCP
- tar
- gzip
- Linux
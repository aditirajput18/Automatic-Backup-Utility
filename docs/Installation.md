# Installation Guide

## Prerequisites

Ensure the following tools are installed on your Linux system:

- Bash 4.0+
- tar
- gzip
- findutils
- OpenSSH Client
- Cron
- Git

Check the installed versions:

```bash
bash --version
tar --version
ssh -V
crontab -V
```

---

## Clone Repository

```bash
git clone https://github.com/yourusername/automatic-backup-utility.git

cd automatic-backup-utility
```

---

## Make Scripts Executable

```bash
chmod +x scripts/*.sh
chmod +x tests/*.sh
chmod +x cron/install_cron.sh
```

---

## Configure Project

Edit the configuration file.

```bash
nano config/backup.conf
```

Configure:

- Source directory
- Backup directory
- Retention days
- SSH settings

---

## Run Backup

```bash
./scripts/backup.sh
```

---

## Schedule Automatic Backup

```bash
./cron/install_cron.sh
```

or

```bash
crontab -e
```

Add

```cron
0 2 * * * /home/user/automatic-backup-utility/scripts/backup.sh
```

---

## Run Tests

```bash
./tests/test_backup.sh

./tests/test_restore.sh
```

---

Installation Complete.
# 🚀 Automatic Backup Utility

> A modular Bash-based backup automation utility for Linux that securely backs up directories, compresses them into timestamped archives, automatically removes outdated backups, supports optional remote backups over SSH, and can be scheduled with Cron.

# 📖 Overview

The **Automatic Backup Utility** is a Linux automation project built entirely with **Bash scripting**. It demonstrates practical Linux administration skills by automating backups, managing retention policies, maintaining detailed logs, and supporting secure remote backup transfers using SSH.

This project is designed for learning and portfolio purposes while following a modular, maintainable repository structure similar to real-world open-source projects.

---

# ✨ Features

* 📂 Backup any directory
* 🗜 Compress backups into `.tar.gz` archives
* 🕒 Automatically generate timestamped backup files
* 🧹 Delete backups older than the configured retention period
* 📝 Separate backup and error logs
* 🔒 Optional remote backup using SSH/SCP
* ⚙️ Cron scheduling for automated backups
* ♻️ Restore backups to any location
* 🧪 Integration test scripts
* 📁 Modular project architecture
* 📚 Comprehensive documentation

---

# 🛠 Technologies Used

* Bash
* Linux
* Cron
* SSH
* SCP
* tar
* gzip
* Git

---

# 📂 Project Structure

```text
automatic-backup-utility/
│
├── config/
│   └── backup.conf
│
├── scripts/
│   ├── backup.sh
│   ├── cleanup.sh
│   ├── restore.sh
│   ├── ssh_backup.sh
│   ├── logger.sh
│   └── utils.sh
│
├── backups/
│
├── logs/
│
├── cron/
│
├── docs/
│
├── tests/
│
├── README.md
├── LICENSE
├── CHANGELOG.md
├── CONTRIBUTING.md
└── .gitignore
```

---

# ⚙️ How It Works

```text
User
 │
 ▼
backup.sh
 │
 ├── Load Configuration
 │
 ├── Validate Source Directory
 │
 ├── Compress Files
 │
 ├── Generate Timestamp
 │
 ├── Save Backup Archive
 │
 ├── Log Operations
 │
 ├── Delete Old Backups
 │
 ├── Upload via SSH (Optional)
 │
 ▼
Backup Completed
```

---

# 🚀 Installation

## Clone the Repository

```bash
git clone https://github.com/yourusername/automatic-backup-utility.git

cd automatic-backup-utility
```

## Make Scripts Executable

```bash
chmod +x scripts/*.sh
chmod +x tests/*.sh
chmod +x cron/install_cron.sh
```

## Configure the Project

Edit the configuration file.

```bash
nano config/backup.conf
```

Update:

* Source directory
* Backup directory
* Retention period
* SSH configuration (optional)

---

# ▶ Running a Backup

```bash
./scripts/backup.sh
```

---

# ♻️ Restoring a Backup

```bash
./scripts/restore.sh backups/backup_YYYY-MM-DD_HH-MM-SS.tar.gz ~/Restore
```

---

# 🔒 Remote Backup

Enable remote backup in:

```bash
config/backup.conf
```

```bash
ENABLE_REMOTE_BACKUP=true
```

Configure:

* Remote username
* Remote host
* SSH key
* Destination directory

Then run:

```bash
./scripts/backup.sh
```

---

# ⏰ Schedule with Cron

Install the default cron job:

```bash
./cron/install_cron.sh
```

Or manually edit your crontab:

```bash
crontab -e
```

Example:

```cron
0 2 * * * /home/user/automatic-backup-utility/scripts/backup.sh
```

Runs every day at **2:00 AM**.

---

# 📝 Logging

The utility automatically generates:

```
logs/

backup.log

error.log

cron.log
```

View logs:

```bash
cat logs/backup.log
```

```bash
cat logs/error.log
```

---

# 🧪 Running Tests

Backup tests

```bash
./tests/test_backup.sh
```

Restore tests

```bash
./tests/test_restore.sh
```

---

# 📚 Documentation

Detailed documentation is available in the **docs/** directory.

* Installation Guide
* Usage Guide
* Architecture
* Troubleshooting

---

# 🔐 Security Features

* SSH key authentication
* Backup verification
* Source directory validation
* Separate error logging
* Modular configuration
* Retention policy enforcement

---

# 📌 Future Improvements

* Email notifications
* Incremental backups
* GPG encryption
* Backup checksum verification
* Docker support
* GitHub Actions CI/CD
* ShellCheck integration
* Backup statistics dashboard

---

# 🤝 Contributing

Contributions are welcome!

Please read **CONTRIBUTING.md** before submitting issues or pull requests.

---

# 📄 License

This project is licensed under the **MIT License**.

---

# 👩‍💻 Author

**Aditi**

Built as a Linux Administration & DevOps automation project to demonstrate:

* Bash Scripting
* Linux System Administration
* Cron Automation
* SSH & SCP
* Logging
* Automation
* Shell Scripting Best Practices

---

## ⭐ If you found this project useful, consider giving it a star!

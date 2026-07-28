# Usage Guide

## Create Backup

```bash
./scripts/backup.sh
```

Example

```
Backup Started...

Compressing...

Backup Successful
```

---

## Restore Backup

```bash
./scripts/restore.sh backups/backup_2026-07-28_02-00-00.tar.gz ~/restore
```

---

## Cleanup Old Backups

```bash
./scripts/cleanup.sh
```

---

## Remote Backup

Enable in

```
config/backup.conf
```

```bash
ENABLE_REMOTE_BACKUP=true
```

Run

```bash
./scripts/backup.sh
```

---

## View Logs

```bash
cat logs/backup.log
```

```bash
cat logs/error.log
```

---

## Run Tests

```bash
./tests/test_backup.sh
```

```bash
./tests/test_restore.sh
```

---

## Cron Jobs

View installed jobs

```bash
crontab -l
```

Edit jobs

```bash
crontab -e
```

---

## Remove Cron Job

```bash
crontab -r
```
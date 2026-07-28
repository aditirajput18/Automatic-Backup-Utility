# Troubleshooting

## Permission Denied

Make scripts executable.

```bash
chmod +x scripts/*.sh
```

---

## Backup Directory Not Found

Check the value of

```bash
BACKUP_DIR
```

inside

```
config/backup.conf
```

---

## Source Directory Missing

Verify

```bash
SOURCE_DIR
```

exists.

---

## SSH Upload Failed

Check SSH connectivity.

```bash
ssh user@server
```

Verify

- SSH key
- Username
- Host
- Port

---

## Cron Not Running

Check service status.

Ubuntu/Debian

```bash
sudo systemctl status cron
```

Fedora/RHEL

```bash
sudo systemctl status crond
```

---

## View Cron Logs

Ubuntu

```bash
grep CRON /var/log/syslog
```

Fedora

```bash
journalctl -u crond
```

---

## Verify Backup Archive

```bash
tar -tzf backup.tar.gz
```

This lists the contents of the archive without extracting it.
#!/bin/bash
# ============================================================
# install_cron.sh
# Installs the Daily Backup Cron Job
# ============================================================

PROJECT_DIR="$HOME/automatic-backup-utility"
BACKUP_SCRIPT="$PROJECT_DIR/scripts/backup.sh"

# Create temporary cron file
TMP_CRON=$(mktemp)

# Preserve existing cron jobs
crontab -l 2>/dev/null > "$TMP_CRON"

# Avoid duplicate cron entries
if grep -q "$BACKUP_SCRIPT" "$TMP_CRON"; then
    echo "Cron job already installed."
    rm "$TMP_CRON"
    exit 0
fi

# Add new cron job
echo "0 2 * * * $BACKUP_SCRIPT >> $PROJECT_DIR/logs/cron.log 2>&1" >> "$TMP_CRON"

# Install cron
crontab "$TMP_CRON"

rm "$TMP_CRON"

echo "========================================="
echo " Backup cron installed successfully!"
echo "========================================="

echo "Current Cron Jobs:"
crontab -l
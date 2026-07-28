#!/bin/bash
# ============================================================
# ssh_backup.sh
# Upload backup archives to a remote server using SSH/SCP
# ============================================================

# Get the project root directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

# Load configuration and utility functions
source "$PROJECT_ROOT/config/backup.conf"
source "$PROJECT_ROOT/scripts/utils.sh"
source "$PROJECT_ROOT/scripts/logger.sh"

# ------------------------------------------------------------
# Check SSH Connection
# ------------------------------------------------------------
check_ssh_connection() {

    print_info "Checking SSH connection..."

    ssh -i "$SSH_KEY" \
        -p "$REMOTE_PORT" \
        -o BatchMode=yes \
        -o ConnectTimeout=5 \
        "$REMOTE_USER@$REMOTE_HOST" "exit" >/dev/null 2>&1

    if [[ $? -ne 0 ]]; then
        log_error "Unable to connect to $REMOTE_HOST via SSH."
        return 1
    fi

    print_success "SSH connection successful."
    return 0
}

# ------------------------------------------------------------
# Ensure Remote Directory Exists
# ------------------------------------------------------------
create_remote_directory() {

    ssh -i "$SSH_KEY" \
        -p "$REMOTE_PORT" \
        "$REMOTE_USER@$REMOTE_HOST" \
        "mkdir -p '$REMOTE_BACKUP_DIR'" >/dev/null 2>&1

    if [[ $? -ne 0 ]]; then
        log_error "Failed to create remote backup directory."
        return 1
    fi

    return 0
}

# ------------------------------------------------------------
# Upload Backup
# ------------------------------------------------------------
upload_backup() {

    local backup_file="$1"

    if [[ ! -f "$backup_file" ]]; then
        log_error "Backup file not found: $backup_file"
        return 1
    fi

    print_info "Uploading backup..."

    scp \
        -i "$SSH_KEY" \
        -P "$REMOTE_PORT" \
        "$backup_file" \
        "$REMOTE_USER@$REMOTE_HOST:$REMOTE_BACKUP_DIR/" \
        >/dev/null 2>&1

    if [[ $? -ne 0 ]]; then
        log_error "Backup upload failed."
        return 1
    fi

    print_success "Backup uploaded successfully."

    log_info "Uploaded $(basename "$backup_file") to remote server."

    return 0
}

# ------------------------------------------------------------
# Verify Upload
# ------------------------------------------------------------
verify_remote_backup() {

    local filename

    filename=$(basename "$1")

    ssh \
        -i "$SSH_KEY" \
        -p "$REMOTE_PORT" \
        "$REMOTE_USER@$REMOTE_HOST" \
        "[ -f '$REMOTE_BACKUP_DIR/$filename' ]" \
        >/dev/null 2>&1

    if [[ $? -ne 0 ]]; then
        log_error "Remote backup verification failed."
        return 1
    fi

    print_success "Remote backup verified."

    return 0
}

# ------------------------------------------------------------
# Remove Old Remote Backups
# ------------------------------------------------------------
cleanup_remote_backups() {

    print_info "Removing old remote backups..."

    ssh \
        -i "$SSH_KEY" \
        -p "$REMOTE_PORT" \
        "$REMOTE_USER@$REMOTE_HOST" \
        "find '$REMOTE_BACKUP_DIR' -name '*.tar.gz' -mtime +$RETENTION_DAYS -delete" \
        >/dev/null 2>&1

    if [[ $? -eq 0 ]]; then
        log_info "Old remote backups removed."
    else
        log_warning "Unable to remove old remote backups."
    fi
}

# ------------------------------------------------------------
# Complete Remote Backup Workflow
# ------------------------------------------------------------
remote_backup() {

    local backup_file="$1"

    if [[ "$ENABLE_REMOTE_BACKUP" != true ]]; then
        log_info "Remote backup disabled."

        return 0
    fi

    check_ssh_connection || return 1

    create_remote_directory || return 1

    upload_backup "$backup_file" || return 1

    verify_remote_backup "$backup_file" || return 1

    cleanup_remote_backups

    print_success "Remote backup completed successfully."

    log_info "Remote backup completed."
}

# ------------------------------------------------------------
# Allow standalone execution
# ------------------------------------------------------------
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then

    if [[ $# -ne 1 ]]; then
        echo "Usage:"
        echo "./ssh_backup.sh <backup-file.tar.gz>"
        exit 1
    fi

    remote_backup "$1"
fi
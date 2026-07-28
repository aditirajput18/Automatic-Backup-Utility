#!/bin/bash
# ============================================================
# restore.sh
# Restore a backup archive created by Automatic Backup Utility
# ============================================================

# ------------------------------------------------------------
# Project Paths
# ------------------------------------------------------------
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

# ------------------------------------------------------------
# Load Configuration & Utilities
# ------------------------------------------------------------
source "$PROJECT_ROOT/config/backup.conf"
source "$PROJECT_ROOT/scripts/utils.sh"
source "$PROJECT_ROOT/scripts/logger.sh"

# ------------------------------------------------------------
# Display Help
# ------------------------------------------------------------
show_help() {
cat << EOF

==========================================================
               Automatic Backup Utility
                     Restore Script
==========================================================

Usage:
    ./restore.sh <backup-file.tar.gz> <restore-directory>

Example:
    ./restore.sh \
    ../backups/backup_2026-07-28_02-00-00.tar.gz \
    ~/restore

EOF
}

# ------------------------------------------------------------
# Validate Archive
# ------------------------------------------------------------
validate_backup() {

    local archive="$1"

    if [[ ! -f "$archive" ]]; then
        print_error "Backup archive not found."

        log_error "Restore failed. Archive does not exist."

        exit 1
    fi

    if [[ ! -s "$archive" ]]; then
        print_error "Backup archive is empty."

        log_error "Restore failed. Archive is empty."

        exit 1
    fi

    return 0
}

# ------------------------------------------------------------
# Create Restore Directory
# ------------------------------------------------------------
prepare_restore_directory() {

    local destination="$1"

    if [[ ! -d "$destination" ]]; then

        mkdir -p "$destination"

        if [[ $? -ne 0 ]]; then
            print_error "Unable to create restore directory."

            log_error "Restore directory creation failed."

            exit 1
        fi
    fi
}

# ------------------------------------------------------------
# Extract Archive
# ------------------------------------------------------------
restore_backup() {

    local archive="$1"
    local destination="$2"

    print_info "Restoring backup..."

    tar -xzf "$archive" -C "$destination"

    if [[ $? -eq 0 ]]; then

        print_success "Restore completed."

        log_info "Backup restored successfully."

        return 0

    else

        print_error "Restore failed."

        log_error "Extraction failed."

        return 1

    fi
}

# ------------------------------------------------------------
# Verify Restore
# ------------------------------------------------------------
verify_restore() {

    local destination="$1"

    local files

    files=$(find "$destination" | wc -l)

    if [[ "$files" -le 1 ]]; then

        print_error "Restore verification failed."

        log_error "No files restored."

        return 1
    fi

    print_success "Restore verified."

    log_info "Restore verification successful."

    return 0
}

# ------------------------------------------------------------
# Display Summary
# ------------------------------------------------------------
show_summary() {

    local archive="$1"
    local destination="$2"

    echo
    echo "==========================================="
    echo " Restore Summary"
    echo "==========================================="

    echo "Archive      : $(basename "$archive")"
    echo "Destination  : $destination"
    echo "Date         : $(date)"

    echo "==========================================="
}

# ------------------------------------------------------------
# Main
# ------------------------------------------------------------
main() {

    show_banner

    if [[ $# -ne 2 ]]; then

        show_help

        exit 1

    fi

    BACKUP_FILE="$1"
    RESTORE_DIR="$2"

    validate_backup "$BACKUP_FILE"

    prepare_restore_directory "$RESTORE_DIR"

    restore_backup "$BACKUP_FILE" "$RESTORE_DIR"

    verify_restore "$RESTORE_DIR"

    show_summary "$BACKUP_FILE" "$RESTORE_DIR"

}

main "$@"
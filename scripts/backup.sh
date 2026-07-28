#!/bin/bash
# ============================================================
# backup.sh
# Automatic Backup Utility
# Main Backup Controller
# ============================================================

set -euo pipefail

# ------------------------------------------------------------
# Project Paths
# ------------------------------------------------------------
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

# ------------------------------------------------------------
# Load Configuration & Modules
# ------------------------------------------------------------
source "$PROJECT_ROOT/config/backup.conf"
source "$PROJECT_ROOT/scripts/utils.sh"
source "$PROJECT_ROOT/scripts/logger.sh"
source "$PROJECT_ROOT/scripts/cleanup.sh"
source "$PROJECT_ROOT/scripts/ssh_backup.sh"

# ------------------------------------------------------------
# Global Variables
# ------------------------------------------------------------
TIMESTAMP=$(generate_timestamp)
BACKUP_NAME="${BACKUP_PREFIX}_${TIMESTAMP}.${BACKUP_FORMAT}"
BACKUP_FILE="${BACKUP_DIR}/${BACKUP_NAME}"

# ------------------------------------------------------------
# Initialise
# ------------------------------------------------------------
initialize() {

    show_banner

    create_directory "$BACKUP_DIR"
    create_directory "$(dirname "$LOG_FILE")"

    check_dependencies

    log_start "backup.sh"

    print_info "Backup Utility Started"
}

# ------------------------------------------------------------
# Validate Configuration
# ------------------------------------------------------------
validate_configuration() {

    print_info "Validating configuration..."

    if ! verify_source_directory "$SOURCE_DIR"; then
        log_error "Source directory not found: $SOURCE_DIR"
        exit 1
    fi

    check_disk_space "$BACKUP_DIR"

    print_success "Configuration validated."
}

# ------------------------------------------------------------
# Create Backup Archive
# ------------------------------------------------------------
create_backup() {

    print_info "Creating backup archive..."

    TAR_OPTIONS=()

    for pattern in "${EXCLUDE_PATTERNS[@]}"
    do
        TAR_OPTIONS+=(--exclude="$pattern")
    done

    tar "${TAR_OPTIONS[@]}" \
        -czf "$BACKUP_FILE" \
        -C "$(dirname "$SOURCE_DIR")" \
        "$(basename "$SOURCE_DIR")"

    if verify_backup "$BACKUP_FILE"; then

        SIZE=$(backup_size "$BACKUP_FILE")

        print_success "Backup created successfully."

        log_backup "$BACKUP_FILE" "$SIZE"

    else

        log_error "Backup verification failed."

        exit 1

    fi
}

# ------------------------------------------------------------
# Optional Remote Backup
# ------------------------------------------------------------
upload_remote_backup() {

    if [[ "$ENABLE_REMOTE_BACKUP" == true ]]; then

        print_info "Uploading backup to remote server..."

        remote_backup "$BACKUP_FILE"

    else

        print_warning "Remote backup is disabled."

    fi
}

# ------------------------------------------------------------
# Display Summary
# ------------------------------------------------------------
display_summary() {

    echo
    echo "=================================================="
    echo "              Backup Summary"
    echo "=================================================="
    echo "Backup Name : $BACKUP_NAME"
    echo "Location    : $BACKUP_FILE"
    echo "Size        : $(backup_size "$BACKUP_FILE")"
    echo "Created On  : $(date)"
    echo "=================================================="
}

# ------------------------------------------------------------
# Main Workflow
# ------------------------------------------------------------
main() {

    initialize

    validate_configuration

    create_backup

    cleanup

    upload_remote_backup

    display_summary

    log_end "backup.sh"

    print_success "Backup process completed successfully."
}

main "$@"
#!/bin/bash
# ============================================================
# cleanup.sh
# Removes old backup archives based on retention policy
# ============================================================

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

# ------------------------------------------------------------
# Find Old Backup Files
# ------------------------------------------------------------
find_old_backups() {

    find "$BACKUP_DIR" \
        -type f \
        -name "*.${BACKUP_FORMAT}" \
        -mtime +"$RETENTION_DAYS"
}

# ------------------------------------------------------------
# Display Old Backups
# ------------------------------------------------------------
list_old_backups() {

    print_info "Searching for old backups..."

    local backups
    backups=$(find_old_backups)

    if [[ -z "$backups" ]]; then
        print_success "No old backups found."
        return 1
    fi

    echo
    echo "Backups older than $RETENTION_DAYS days:"
    echo "----------------------------------------"

    echo "$backups"

    echo
}

# ------------------------------------------------------------
# Delete Old Backups
# ------------------------------------------------------------
delete_old_backups() {

    local deleted=0

    while IFS= read -r file
    do
        [[ -z "$file" ]] && continue

        if rm -f "$file"; then

            ((deleted++))

            print_success "Deleted: $(basename "$file")"

            log_info "Deleted old backup: $(basename "$file")"

        else

            print_error "Unable to delete: $(basename "$file")"

            log_error "Failed to delete: $file"

        fi

    done < <(find_old_backups)

    log_cleanup "$deleted"

    echo
    print_info "$deleted backup(s) removed."

    return 0
}

# ------------------------------------------------------------
# Calculate Space Recovered
# ------------------------------------------------------------
calculate_space_saved() {

    print_info "Current backup directory size:"

    du -sh "$BACKUP_DIR"
}

# ------------------------------------------------------------
# Cleanup Workflow
# ------------------------------------------------------------
cleanup() {

    print_info "Starting cleanup process..."

    create_directory "$BACKUP_DIR"

    list_old_backups

    delete_old_backups

    calculate_space_saved

    print_success "Cleanup completed successfully."
}

# ------------------------------------------------------------
# Main
# ------------------------------------------------------------
main() {

    show_banner

    log_start "cleanup.sh"

    cleanup

    log_end "cleanup.sh"
}

main "$@"
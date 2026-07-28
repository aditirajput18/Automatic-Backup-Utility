#!/bin/bash
# ============================================================
# logger.sh
# Logging Module for Automatic Backup Utility
# ============================================================

# Prevent multiple sourcing
[[ -n "${LOGGER_LOADED:-}" ]] && return
LOGGER_LOADED=1

# ------------------------------------------------------------
# Project Paths
# ------------------------------------------------------------
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

# ------------------------------------------------------------
# Load Configuration
# ------------------------------------------------------------
source "$PROJECT_ROOT/config/backup.conf"

# ------------------------------------------------------------
# Create Log Directory
# ------------------------------------------------------------
mkdir -p "$(dirname "$LOG_FILE")"

touch "$LOG_FILE"
touch "$ERROR_LOG"

# ------------------------------------------------------------
# Generate Timestamp
# ------------------------------------------------------------
timestamp() {
    date +"%Y-%m-%d %H:%M:%S"
}

# ------------------------------------------------------------
# Generic Logger
# ------------------------------------------------------------
write_log() {

    local level="$1"
    local message="$2"
    local logfile="$3"

    echo "$(timestamp) [$level] $message" >> "$logfile"
}

# ------------------------------------------------------------
# INFO
# ------------------------------------------------------------
log_info() {

    local message="$1"

    write_log "INFO" "$message" "$LOG_FILE"
}

# ------------------------------------------------------------
# SUCCESS
# ------------------------------------------------------------
log_success() {

    local message="$1"

    write_log "SUCCESS" "$message" "$LOG_FILE"
}

# ------------------------------------------------------------
# WARNING
# ------------------------------------------------------------
log_warning() {

    local message="$1"

    write_log "WARNING" "$message" "$LOG_FILE"
}

# ------------------------------------------------------------
# ERROR
# ------------------------------------------------------------
log_error() {

    local message="$1"

    write_log "ERROR" "$message" "$ERROR_LOG"
}

# ------------------------------------------------------------
# DEBUG
# ------------------------------------------------------------
log_debug() {

    local message="$1"

    if [[ "$LOG_LEVEL" == "DEBUG" ]]; then
        write_log "DEBUG" "$message" "$LOG_FILE"
    fi
}

# ------------------------------------------------------------
# Log Script Start
# ------------------------------------------------------------
log_start() {

    local script_name="$1"

    log_info "==============================================="
    log_info "Starting: $script_name"
    log_info "User: $(whoami)"
    log_info "Host: $(hostname)"
    log_info "Date: $(timestamp)"
    log_info "==============================================="
}

# ------------------------------------------------------------
# Log Script End
# ------------------------------------------------------------
log_end() {

    local script_name="$1"

    log_info "Completed: $script_name"
    log_info "==============================================="
}

# ------------------------------------------------------------
# Log Backup Details
# ------------------------------------------------------------
log_backup() {

    local archive="$1"
    local size="$2"

    log_success "Backup Created"
    log_info "Archive : $(basename "$archive")"
    log_info "Size    : $size"
}

# ------------------------------------------------------------
# Log Restore Details
# ------------------------------------------------------------
log_restore() {

    local archive="$1"
    local destination="$2"

    log_success "Restore Completed"
    log_info "Archive     : $(basename "$archive")"
    log_info "Destination : $destination"
}

# ------------------------------------------------------------
# Log Remote Upload
# ------------------------------------------------------------
log_remote_backup() {

    local host="$1"
    local archive="$2"

    log_success "Remote Upload Successful"
    log_info "Server  : $host"
    log_info "Archive : $(basename "$archive")"
}

# ------------------------------------------------------------
# Log Cleanup
# ------------------------------------------------------------
log_cleanup() {

    local deleted="$1"

    log_info "Cleanup completed."
    log_info "Old backups removed: $deleted"
}

# ------------------------------------------------------------
# Print Log File
# ------------------------------------------------------------
show_logs() {

    echo "================ Backup Log ================"
    cat "$LOG_FILE"

    echo
    echo "================ Error Log ================="
    cat "$ERROR_LOG"
}

# ------------------------------------------------------------
# Clear Logs
# ------------------------------------------------------------
clear_logs() {

    > "$LOG_FILE"
    > "$ERROR_LOG"

    log_info "Log files cleared."
}

# ------------------------------------------------------------
# Archive Logs
# ------------------------------------------------------------
archive_logs() {

    local archive_name
    archive_name="logs_$(date +"%Y-%m-%d_%H-%M-%S").tar.gz"

    tar -czf "$PROJECT_ROOT/logs/$archive_name" \
        "$LOG_FILE" \
        "$ERROR_LOG" >/dev/null 2>&1

    log_info "Logs archived as $archive_name"
}
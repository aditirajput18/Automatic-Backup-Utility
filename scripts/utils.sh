#!/bin/bash
# ============================================================
# utils.sh
# Utility functions for Automatic Backup Utility
# ============================================================

# Prevent multiple sourcing
[[ -n "${UTILS_LOADED:-}" ]] && return
UTILS_LOADED=1

# -----------------------------
# Colours
# -----------------------------
RED="\033[0;31m"
GREEN="\033[0;32m"
YELLOW="\033[1;33m"
BLUE="\033[0;34m"
NC="\033[0m"

# -----------------------------
# Print Functions
# -----------------------------

print_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# -----------------------------
# Timestamp
# -----------------------------

generate_timestamp() {
    date +"%Y-%m-%d_%H-%M-%S"
}

# -----------------------------
# Check Directory Exists
# -----------------------------

directory_exists() {
    [[ -d "$1" ]]
}

# -----------------------------
# Create Directory
# -----------------------------

create_directory() {
    local dir="$1"

    if [[ ! -d "$dir" ]]; then
        mkdir -p "$dir"
    fi
}

# -----------------------------
# Check File Exists
# -----------------------------

file_exists() {
    [[ -f "$1" ]]
}

# -----------------------------
# Check Command Exists
# -----------------------------

command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# -----------------------------
# Verify Required Commands
# -----------------------------

check_dependencies() {

    local commands=(
        tar
        find
        date
        gzip
        ssh
        scp
    )

    for cmd in "${commands[@]}"
    do
        if ! command_exists "$cmd"; then
            print_error "$cmd is not installed."
            exit 1
        fi
    done
}

# -----------------------------
# Verify Source Directory
# -----------------------------

verify_source_directory() {

    local source="$1"

    if [[ ! -d "$source" ]]; then
        print_error "Source directory does not exist."

        return 1
    fi

    return 0
}

# -----------------------------
# Verify Backup Archive
# -----------------------------

verify_backup() {

    local archive="$1"

    if [[ ! -f "$archive" ]]; then
        print_error "Backup archive not found."

        return 1
    fi

    if [[ ! -s "$archive" ]]; then
        print_error "Backup archive is empty."

        return 1
    fi

    return 0
}

# -----------------------------
# Check Free Disk Space
# -----------------------------

check_disk_space() {

    local directory="$1"

    local available

    available=$(df "$directory" | awk 'NR==2 {print $4}')

    if [[ "$available" -lt 102400 ]]; then
        print_warning "Low disk space detected."
    fi
}

# -----------------------------
# Calculate Backup Size
# -----------------------------

backup_size() {

    local archive="$1"

    du -h "$archive" | cut -f1
}

# -----------------------------
# Confirm Action
# -----------------------------

confirm() {

    read -rp "$1 [y/N]: " answer

    case "$answer" in
        y|Y|yes|YES)
            return 0
            ;;
        *)
            return 1
            ;;
    esac
}

# -----------------------------
# Spinner
# -----------------------------

spinner() {

    local pid=$1
    local delay=0.1
    local spin='|/-\'

    while ps -p "$pid" >/dev/null 2>&1
    do
        for i in {0..3}
        do
            printf "\r[%c] Processing..." "${spin:$i:1}"
            sleep "$delay"
        done
    done

    printf "\r"
}

# -----------------------------
# Print Banner
# -----------------------------

show_banner() {

cat << "EOF"

=====================================================
          Automatic Backup Utility v1.0
=====================================================

EOF

}

# -----------------------------
# Exit Handler
# -----------------------------

exit_on_error() {

    local code="$1"
    local message="$2"

    if [[ "$code" -ne 0 ]]; then
        print_error "$message"
        exit "$code"
    fi
}
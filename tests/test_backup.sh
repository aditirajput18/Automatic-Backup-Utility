#!/bin/bash
# ============================================================
# test_backup.sh
# Unit Tests for backup.sh
# ============================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

source "$PROJECT_ROOT/config/backup.conf"

PASS=0
FAIL=0

# ------------------------------------------------------------
# Helper Functions
# ------------------------------------------------------------
pass() {
    echo "✅ PASS: $1"
    ((PASS++))
}

fail() {
    echo "❌ FAIL: $1"
    ((FAIL++))
}

# ------------------------------------------------------------
# Test 1 - Source Directory Exists
# ------------------------------------------------------------
echo "Running Test 1..."

if [[ -d "$SOURCE_DIR" ]]; then
    pass "Source directory exists."
else
    fail "Source directory not found."
fi

# ------------------------------------------------------------
# Test 2 - Backup Directory Exists
# ------------------------------------------------------------
echo "Running Test 2..."

mkdir -p "$BACKUP_DIR"

if [[ -d "$BACKUP_DIR" ]]; then
    pass "Backup directory exists."
else
    fail "Backup directory missing."
fi

# ------------------------------------------------------------
# Test 3 - Backup Script Exists
# ------------------------------------------------------------
echo "Running Test 3..."

if [[ -f "$PROJECT_ROOT/scripts/backup.sh" ]]; then
    pass "backup.sh found."
else
    fail "backup.sh missing."
fi

# ------------------------------------------------------------
# Test 4 - Execute Backup
# ------------------------------------------------------------
echo "Running Test 4..."

bash "$PROJECT_ROOT/scripts/backup.sh"

if [[ $? -eq 0 ]]; then
    pass "Backup executed successfully."
else
    fail "Backup execution failed."
fi

# ------------------------------------------------------------
# Test 5 - Archive Created
# ------------------------------------------------------------
echo "Running Test 5..."

LATEST=$(find "$BACKUP_DIR" -type f -name "*.tar.gz" | tail -1)

if [[ -f "$LATEST" ]]; then
    pass "Backup archive created."
else
    fail "Backup archive missing."
fi

# ------------------------------------------------------------
# Test 6 - Archive Size
# ------------------------------------------------------------
echo "Running Test 6..."

if [[ -s "$LATEST" ]]; then
    pass "Archive is not empty."
else
    fail "Archive is empty."
fi

# ------------------------------------------------------------
# Test Summary
# ------------------------------------------------------------
echo
echo "===================================="
echo " Backup Test Results"
echo "===================================="

echo "Passed : $PASS"
echo "Failed : $FAIL"

echo "===================================="

if [[ $FAIL -eq 0 ]]; then
    echo "All backup tests passed."
    exit 0
else
    echo "Some tests failed."
    exit 1
fi
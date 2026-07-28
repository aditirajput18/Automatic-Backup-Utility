#!/bin/bash
# ============================================================
# test_restore.sh
# Unit Tests for restore.sh
# ============================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

source "$PROJECT_ROOT/config/backup.conf"

PASS=0
FAIL=0

RESTORE_DIR="/tmp/backup_restore_test"

pass() {
    echo "✅ PASS: $1"
    ((PASS++))
}

fail() {
    echo "❌ FAIL: $1"
    ((FAIL++))
}

# ------------------------------------------------------------
# Test 1 - Restore Script Exists
# ------------------------------------------------------------
echo "Running Test 1..."

if [[ -f "$PROJECT_ROOT/scripts/restore.sh" ]]; then
    pass "restore.sh found."
else
    fail "restore.sh missing."
fi

# ------------------------------------------------------------
# Test 2 - Backup Archive Exists
# ------------------------------------------------------------
echo "Running Test 2..."

LATEST=$(find "$BACKUP_DIR" -type f -name "*.tar.gz" | tail -1)

if [[ -f "$LATEST" ]]; then
    pass "Backup archive available."
else
    fail "No backup archive found."
    exit 1
fi

# ------------------------------------------------------------
# Test 3 - Execute Restore
# ------------------------------------------------------------
echo "Running Test 3..."

mkdir -p "$RESTORE_DIR"

bash "$PROJECT_ROOT/scripts/restore.sh" \
"$LATEST" \
"$RESTORE_DIR"

if [[ $? -eq 0 ]]; then
    pass "Restore executed successfully."
else
    fail "Restore failed."
fi

# ------------------------------------------------------------
# Test 4 - Verify Files Restored
# ------------------------------------------------------------
echo "Running Test 4..."

COUNT=$(find "$RESTORE_DIR" | wc -l)

if [[ "$COUNT" -gt 1 ]]; then
    pass "Files restored successfully."
else
    fail "Restore directory is empty."
fi

# ------------------------------------------------------------
# Test 5 - Cleanup Test Files
# ------------------------------------------------------------
echo "Running Test 5..."

rm -rf "$RESTORE_DIR"

if [[ ! -d "$RESTORE_DIR" ]]; then
    pass "Cleanup successful."
else
    fail "Cleanup failed."
fi

# ------------------------------------------------------------
# Test Summary
# ------------------------------------------------------------
echo
echo "===================================="
echo " Restore Test Results"
echo "===================================="

echo "Passed : $PASS"
echo "Failed : $FAIL"

echo "===================================="

if [[ $FAIL -eq 0 ]]; then
    echo "All restore tests passed."
    exit 0
else
    echo "Some tests failed."
    exit 1
fi
#!/bin/sh

MOUNT_PATH="${MOUNT_PATH:-/mnt/test}"   # Path where PVC is mounted
TEST_FILE="$MOUNT_PATH/testfile"
BLOCK_SIZE="${BLOCK_SIZE:-1M}"
COUNT="${COUNT:-10}"

echo "=== Starting write test ==="
dd if=/dev/zero of="$TEST_FILE" bs=$BLOCK_SIZE count=$COUNT oflag=direct status=progress
echo "Write test completed."

echo "=== Starting read test ==="
dd if="$TEST_FILE" of=/dev/null bs=$BLOCK_SIZE count=$COUNT iflag=direct status=progress
echo "Read test completed."

echo "=== Cleaning up test file ==="
rm -f "$TEST_FILE"
echo "Done."

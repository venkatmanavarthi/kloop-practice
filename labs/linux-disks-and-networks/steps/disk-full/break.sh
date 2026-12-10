set -e
cd "$LAB_DIR"
rm -f /data/uploads/order-1[0-9]*[0-9][0-9][0-9][0-9].pdf
fallocate -l 15M /data/logs/debug.log 2>/dev/null || head -c 15728640 /dev/zero > /data/logs/debug.log

set -e
cd "$LAB_DIR"
grep -q 'inventory.internal' /etc/hosts || echo '127.0.0.1 inventory.internal' >> /etc/hosts

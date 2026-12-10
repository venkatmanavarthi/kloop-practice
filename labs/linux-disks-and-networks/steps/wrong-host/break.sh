set -e
cd "$LAB_DIR"
grep -v db.internal /etc/hosts > /tmp/hosts; cat /tmp/hosts > /etc/hosts
echo '10.99.0.5 db.internal    # the old database server' >> /etc/hosts

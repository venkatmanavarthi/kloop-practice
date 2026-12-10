set -e
cd "$LAB_DIR"
grep -v db.internal /etc/hosts > /tmp/hosts; cat /tmp/hosts > /etc/hosts
echo '127.0.0.1 db.internal' >> /etc/hosts
pgrep -f '[n]c -lk 127.0.0.1 5432' >/dev/null || ./services.sh >/dev/null

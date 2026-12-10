# Starts as root to prepare its folders, then runs the servers as the app user.
set -e
if [ -n "$DB_PASSWORD_FILE" ]; then DB_PASSWORD=$(cat "$DB_PASSWORD_FILE"); fi
if [ "$DB_PASSWORD" != "pg-7Hq2x" ]; then echo "entrypoint: wrong or missing database password" >&2; exit 1; fi
mkdir -p /var/cache/shop
echo "started $(date)" > /tmp/started
chown app /var/cache/shop
# The shop on 8080; the admin pages on 9000, for operators only.
exec su -s /bin/sh app -c 'httpd -p 8080 -h /www && exec httpd -f -p 9000 -h /admin'

# The API connects to the database once, at startup, and exits if it can't.
if [ -z "$DB_PASSWORD" ]; then
  echo "api: DB_PASSWORD is empty, refusing to start" >&2; exit 1
fi
if [ "$DB_PASSWORD" != "s3cret" ]; then
  echo "api: password authentication failed for user $DB_USER" >&2; exit 1
fi
if ! wget -q -T 2 -O /dev/null http://db:5432/ready; then
  echo "api: can't connect to db:5432: connection refused" >&2; exit 1
fi
mkdir -p /www
printf '{"items": ["espresso", "flat white", "cortado"], "served_by": "%s"}\n' "$(hostname)" > /www/items.json
echo "api: connected to db, listening on :8081"
exec httpd -f -p 8081 -h /www

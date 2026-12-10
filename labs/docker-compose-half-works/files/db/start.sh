# A stand-in database: it takes a few seconds before it accepts connections.
echo "db: replaying the write-ahead log…"
sleep 6
mkdir -p /www && echo ok > /www/ready
echo "db: ready to accept connections on :5432"
exec httpd -f -p 5432 -h /www

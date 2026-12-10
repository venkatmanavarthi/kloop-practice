# Like a server coming back up: mount the data disk, start the services.
# The data disk: small, so it fills up fast.
mountpoint -q /data || { mkdir -p /data && mount -t tmpfs -o size=24m tmpfs /data; }
mkdir -p /data/uploads /data/cache /data/logs
cd /lab 2>/dev/null || exit 0
command -v busybox >/dev/null && command -v nc >/dev/null && ./services.sh >/dev/null 2>&1
true

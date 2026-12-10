set -e
cd "$LAB_DIR"
# Tools the lab uses, on top of Ubuntu's base image. Mirrors time out now and then: retry.
export DEBIAN_FRONTEND=noninteractive
if ! command -v ss >/dev/null || ! command -v busybox >/dev/null || ! command -v nano >/dev/null; then
  for i in 1 2 3 4; do
    apt-get update -qq >/dev/null 2>&1 && apt-get install -y -qq --no-install-recommends iproute2 lsof curl netcat-openbsd less psmisc busybox procps nano vim-tiny >/dev/null 2>&1 && break
    if [ $i = 4 ]; then apt-get update && apt-get install -y --no-install-recommends iproute2 lsof curl netcat-openbsd less psmisc busybox procps nano vim-tiny; fi
    sleep 5
  done
fi
mkdir -p notes
# The data disk: small, so it fills up fast.
mountpoint -q /data || { mkdir -p /data && mount -t tmpfs -o size=24m tmpfs /data; }
mkdir -p /data/uploads /data/cache /data/logs
for i in $(seq 1 10); do head -c 204800 /dev/urandom > /data/uploads/order-$i.pdf; done
for i in 1 2 3; do head -c 2097152 /dev/urandom > /data/cache/thumbs-$i.bin; done
head -c 524288 /dev/urandom | base64 > /data/logs/app.log
./services.sh >/dev/null

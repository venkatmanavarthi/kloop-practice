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
# backup already exists on Ubuntu, as a system user that can't log in: give everyone a shell.
for u in alice bob backup shopapp; do id "$u" >/dev/null 2>&1 || useradd -m -s /bin/bash "$u"; usermod -s /bin/bash "$u"; done
mkdir -p backups team

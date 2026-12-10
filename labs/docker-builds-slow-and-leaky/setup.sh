set -e
cd "$LAB_DIR"
chmod +x build.sh app/install-deps.sh
docker pull -q alpine:3.20 >/dev/null
# Warm the cache: the compiler download happens once.
sh build.sh >/tmp/setup-build.log 2>&1 || { tail -n 20 /tmp/setup-build.log; exit 1; }

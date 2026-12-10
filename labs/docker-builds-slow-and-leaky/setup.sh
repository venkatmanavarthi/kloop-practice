set -e
cd "$LAB_DIR"
chmod +x build.sh app/install-deps.sh
for i in 1 2 3 4; do docker pull -q alpine:3.20 >/dev/null 2>&1 && break; [ $i = 4 ] && docker pull -q alpine:3.20; sleep 5; done
# Warm the cache: the compiler download happens once.
sh build.sh >/tmp/setup-build.log 2>&1 || { tail -n 20 /tmp/setup-build.log; exit 1; }

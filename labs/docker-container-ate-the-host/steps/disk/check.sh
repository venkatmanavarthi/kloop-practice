cd "$LAB_DIR"
now() { awk '{printf "%d", $1 * 1000}' /proc/uptime; }
fail() { echo "✗ $1"; exit 1; }
docker volume inspect shop-db >/dev/null 2>&1 || fail "The shop-db volume is gone, and the orders with it."
data=$(docker run --rm -v shop-db:/data busybox:1.36 cat /data/orders.db 2>/dev/null)
case "$data" in *"order 2"*) ;; *) fail "shop-db exists, but the orders aren't in it any more." ;; esac
for c in worker api ticker; do
  [ "$(docker inspect -f '{{.State.Running}}' $c 2>/dev/null)" = true ] || fail "The $c container isn't running any more. Run ./run.sh and clean up without stopping it."
done
stopped=$(docker ps -aq --filter status=exited | wc -l)
[ "$stopped" = 0 ] || fail "$stopped stopped containers are still there (docker ps -a)."
dangling=$(docker images -qf dangling=true | wc -l)
[ "$dangling" = 0 ] || fail "$dangling dangling <none> images are still there."
anon=$(docker volume ls -qf dangling=true | grep -vx shop-db | wc -l)
[ "$anon" = 0 ] || fail "$anon unused anonymous volumes are still there."
cache=$(docker buildx du 2>/dev/null | awk '/^Total:/ {print $2}')
case "$cache" in ""|0B|0) ;; *MB|*GB) fail "The build cache still holds $cache." ;; esac
echo "✓ The junk is gone, the shop still runs, and shop-db still holds the orders."

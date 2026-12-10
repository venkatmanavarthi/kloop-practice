cd "$LAB_DIR"
docker rm -f shop-check >/dev/null 2>&1
if ! out=$(docker build -q -t shop:check app 2>&1); then
  echo "✗ docker build -t shop app fails:"
  echo "$out" | tail -n 15
  exit 1
fi
docker run -d --name shop-check -p 18080:8080 shop:check >/dev/null
sleep 1
if [ "$(docker inspect -f '{{.State.Running}}' shop-check)" != true ]; then
  echo "✗ The image builds, but the container exits right away. Its logs:"
  docker logs shop-check 2>&1 | tail -n 10
  docker rm -f shop-check >/dev/null 2>&1
  exit 1
fi
page=$(wget -qO- -T 3 http://localhost:18080/ 2>&1)
case "$page" in
  *"<h1>Shop</h1>"*) ;;
  *) echo "✗ The container runs, but the site doesn't answer on port 8080: $page"; docker rm -f shop-check >/dev/null 2>&1; exit 1 ;;
esac

uid=$(docker exec shop-check id -u)
if [ "$uid" = 0 ]; then
  echo "✗ The container still runs as root (uid 0)."
  docker rm -f shop-check >/dev/null 2>&1; exit 1
fi
if ! docker exec shop-check cat /app/data/starts.log 2>/dev/null | grep -q 'start shop'; then
  echo "✗ It runs as uid $uid, but the start log (data/starts.log) isn't written. Can that user write to /app/data?"
  docker rm -f shop-check >/dev/null 2>&1; exit 1
fi

start=$(date +%s)
docker stop shop-check >/dev/null
took=$(( $(date +%s) - start ))
docker rm -f shop-check >/dev/null 2>&1
if [ "$took" -ge 5 ]; then
  echo "✗ docker stop took ${took}s. Make the container stop within a couple of seconds."
  exit 1
fi

echo "✓ The image runs as uid $uid, still writes its start log, and stops in ${took}s."

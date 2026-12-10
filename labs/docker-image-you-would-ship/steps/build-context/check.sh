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

if [ ! -f app/.dockerignore ]; then
  echo "✗ It works, but app/.dockerignore is gone. Fix the rule instead: it still keeps logs and .git out."
  docker rm -f shop-check >/dev/null 2>&1; exit 1
fi
docker rm -f shop-check >/dev/null 2>&1
echo "✓ The build context has the config again, and the image builds and serves the site."

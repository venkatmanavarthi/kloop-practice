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

docker rm -f shop-check >/dev/null 2>&1
if [ ! -f app/fixtures/catalog-dump.bin ]; then
  echo "✗ app/fixtures/catalog-dump.bin is gone. The tests need it: keep it in the project, just not in the image."
  exit 1
fi
size=$(docker image inspect -f '{{.Size}}' shop:check)
mb=$((size / 1000000))
if [ "$mb" -ge 25 ]; then
  echo "✗ The image is still ${mb} MB. Get it under 25 MB."
  exit 1
fi
echo "✓ The image is ${mb} MB, and the fixtures stay in the project."

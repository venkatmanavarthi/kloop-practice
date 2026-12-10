cd "$LAB_DIR"
if ! out=$(sh run.sh 2>&1); then echo "✗ ./run.sh fails:"; echo "$out" | tail -n 10; exit 1; fi
sleep 3
state=$(docker inspect -f '{{.State.Running}} {{.RestartCount}}' api 2>&1)
if [ "$state" != "true 0" ]; then
  echo "✗ The api container isn't staying up (running, restarts: $state). Its last logs:"
  docker logs --tail 5 api 2>&1
  exit 1
fi
h=$(wget -qO- -T 3 http://localhost:8080/health 2>&1)
if [ "$h" != ok ]; then
  echo "✗ localhost:8080/health doesn't answer: $h"
  echo "  api: $(docker inspect -f '{{.State.Status}}, restarted {{.RestartCount}} times' api 2>&1)"
  exit 1
fi
o=$(wget -qO- -T 5 http://localhost:8080/cgi-bin/orders 2>&1)
case "$o" in
  *'"item": "apple"'*|*'"item":"apple"'*) ;;
  *) echo "✗ /cgi-bin/orders doesn't return the orders: $o"; exit 1 ;;
esac
echo "✓ The API finds its config, stays up and serves the orders."

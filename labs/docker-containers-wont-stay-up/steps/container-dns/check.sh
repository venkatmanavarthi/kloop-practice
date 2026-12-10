cd "$LAB_DIR"
if ! out=$(sh run.sh 2>&1); then echo "✗ ./run.sh fails:"; echo "$out" | tail -n 10; exit 1; fi
sleep 3
if ! grep -q '^DB_URL=http://db:8081' config/api.conf; then
  echo "✗ config/api.conf should still say DB_URL=http://db:8081: reach the database by name, not by address."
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
echo "✓ The API finds the database by name on a user-defined network."

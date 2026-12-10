cd "$LAB_DIR"
if ! out=$(sh run.sh 2>&1); then echo "✗ ./run.sh fails:"; echo "$out" | tail -n 10; exit 1; fi
sleep 3
h=$(wget -qO- -T 3 http://localhost:8080/health 2>&1)
if [ "$h" != ok ]; then
  echo "✗ localhost:8080/health doesn't answer: $h"
  echo "  api: $(docker inspect -f '{{.State.Status}}, restarted {{.RestartCount}} times' api 2>&1)"
  exit 1
fi
marker="check-$(date +%s)"
docker exec db sh -c "echo '[{\"id\": 7, \"item\": \"$marker\", \"qty\": 1}]' > /data/orders.json"
if ! out=$(sh run.sh 2>&1); then echo "✗ ./run.sh fails the second time:"; echo "$out" | tail -n 10; exit 1; fi
sleep 3
o=$(wget -qO- -T 5 http://localhost:8080/cgi-bin/orders 2>&1)
case "$o" in
  *"$marker"*) ;;
  *) echo "✗ An order written before ./run.sh is gone after it. Orders now: $o"; exit 1 ;;
esac
echo "✓ Orders survive a redeploy: the database keeps them in a volume."

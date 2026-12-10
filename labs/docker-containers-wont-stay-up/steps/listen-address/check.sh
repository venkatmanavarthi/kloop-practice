cd "$LAB_DIR"
if ! out=$(sh run.sh 2>&1); then echo "✗ ./run.sh fails:"; echo "$out" | tail -n 10; exit 1; fi
sleep 3
h=$(wget -qO- -T 3 http://localhost:8080/health 2>&1)
if [ "$h" != ok ]; then
  echo "✗ localhost:8080/health doesn't answer: $h"
  echo "  api: $(docker inspect -f '{{.State.Status}}, restarted {{.RestartCount}} times' api 2>&1)"
  exit 1
fi
echo "✓ The API listens on all interfaces, and the published port reaches it."

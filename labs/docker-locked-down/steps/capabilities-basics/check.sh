cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
docker inspect capcheck >/dev/null 2>&1 || fail "There's no container called capcheck (docker ps -a)."
docker inspect -f '{{.HostConfig.CapDrop}}' capcheck | grep -qi all || fail "capcheck didn't drop ALL capabilities."
docker logs capcheck 2>&1 | grep -q 'CapEff:[[:space:]]*0000000000000000' || fail "capcheck's output doesn't show an empty CapEff."
echo "✓ With --cap-drop ALL, root in the container has no capabilities at all."

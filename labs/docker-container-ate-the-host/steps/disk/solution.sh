set -e
cd "$LAB_DIR"
docker container prune -f >/dev/null
docker image prune -f >/dev/null
docker builder prune -af >/dev/null
docker volume prune -f >/dev/null

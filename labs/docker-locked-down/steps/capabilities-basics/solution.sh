set -e
cd "$LAB_DIR"
docker rm -f capcheck >/dev/null 2>&1 || true
docker run --name capcheck --cap-drop ALL busybox:1.36 grep CapEff /proc/self/status >/dev/null

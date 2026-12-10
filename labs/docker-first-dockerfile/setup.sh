set -e
cd "$LAB_DIR"
chmod +x build.sh run.sh
docker pull -q busybox:1.36 >/dev/null

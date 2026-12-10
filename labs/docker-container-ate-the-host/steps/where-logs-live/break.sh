set -e
cd "$LAB_DIR"
mkdir -p notes
./run.sh >/dev/null 2>&1 || true

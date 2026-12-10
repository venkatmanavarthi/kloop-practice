set -e
cd "$LAB_DIR"
docker build -q -t shop app >/dev/null
mkdir -p notes
docker images --format "{{.Size}}" shop:latest > notes/size.txt

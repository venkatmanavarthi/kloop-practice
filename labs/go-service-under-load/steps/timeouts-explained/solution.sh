set -e
cd "$LAB_DIR"
mkdir -p notes
timeout 60 go run ./learn/slowclient > notes/client-timeout.txt

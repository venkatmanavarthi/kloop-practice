set -e
cd "$LAB_DIR"
mkdir -p notes
go run ./learn/ctxdemo > notes/ctx-err.txt

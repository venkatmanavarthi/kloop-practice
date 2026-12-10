set -e
cd "$LAB_DIR"
# Warm the build cache so the first build in the terminal is quick.
go build ./... && go test ./... >/dev/null

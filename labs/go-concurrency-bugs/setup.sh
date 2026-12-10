set -e
cd "$LAB_DIR"
# Warm the build cache, including the race detector's runtime.
go build ./...
go test -race -run XXX ./... >/dev/null

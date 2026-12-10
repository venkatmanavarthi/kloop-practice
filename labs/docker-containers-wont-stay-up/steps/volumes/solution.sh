set -e
cd "$LAB_DIR"
docker volume create notes >/dev/null
docker run --rm -v notes:/data busybox:1.36 sh -c 'echo "remember me" > /data/hello.txt'

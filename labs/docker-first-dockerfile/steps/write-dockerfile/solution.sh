set -e
cd "$LAB_DIR"
mkdir -p hello
echo "Hello from my first image" > hello/message.txt
printf 'FROM busybox:1.36
COPY message.txt /message.txt
CMD ["cat", "/message.txt"]
' > hello/Dockerfile
docker build -q -t hello:1 hello >/dev/null

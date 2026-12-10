set -e
cd "$LAB_DIR"
mkdir -p notes /tmp/leaky
printf 'FROM busybox:1.36
RUN echo "demo-pass-4417" > /password.txt
RUN rm /password.txt
' > /tmp/leaky/Dockerfile
docker build -q -t leaky-demo /tmp/leaky >/dev/null

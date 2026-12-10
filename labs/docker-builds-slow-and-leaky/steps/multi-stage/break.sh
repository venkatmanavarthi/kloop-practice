set -e
cd "$LAB_DIR"
cat > app/Dockerfile <<'EOF'
FROM alpine:3.20
RUN apk add --no-cache gcc musl-dev
WORKDIR /src
COPY deps.txt install-deps.sh ./
RUN --mount=type=secret,id=registry_token ./install-deps.sh
COPY src/ ./
RUN gcc -O2 -static -o hello hello.c
RUN cp hello /usr/local/bin/hello && cp greeting.txt /etc/greeting.txt
# Stamp every image with the build it came from.
ARG BUILD_ID=dev
LABEL build-id=$BUILD_ID
CMD ["hello"]
EOF

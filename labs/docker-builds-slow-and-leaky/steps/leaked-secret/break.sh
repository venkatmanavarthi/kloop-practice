set -e
cd "$LAB_DIR"
cat > app/Dockerfile <<'EOF'
FROM alpine:3.20 AS build
RUN apk add --no-cache gcc musl-dev
WORKDIR /src
COPY src/ ./
RUN gcc -O2 -static -o hello hello.c

FROM alpine:3.20
# Install the dependencies in the image that uses them.
WORKDIR /opt/app
COPY deps.txt install-deps.sh .registry-token ./
RUN ./install-deps.sh && rm .registry-token
COPY --from=build /src/hello /usr/local/bin/hello
COPY src/greeting.txt /etc/greeting.txt
# Stamp every image with the build it came from.
ARG BUILD_ID=dev
LABEL build-id=$BUILD_ID
CMD ["hello"]
EOF
cat > build.sh <<'EOF'
#!/bin/sh
# Builds the shop image, stamped with a unique build id, the way CI does.
set -e
cd "$(dirname "$0")"
docker build -t shop:latest --build-arg BUILD_ID="$(date +%s)-$RANDOM" app
EOF
chmod +x build.sh
printf "" > app/.dockerignore

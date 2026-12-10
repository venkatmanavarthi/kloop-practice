set -e
cd "$LAB_DIR"
cat > app/Dockerfile <<'EOF'
FROM alpine:3.20 AS build
RUN apk add --no-cache gcc musl-dev
WORKDIR /src
# Stamp every image with the build it came from.
ARG BUILD_ID=dev
LABEL build-id=$BUILD_ID
COPY deps.txt install-deps.sh ./
RUN --mount=type=secret,id=registry_token ./install-deps.sh
COPY src/ ./
RUN gcc -O2 -static -o hello hello.c

FROM alpine:3.20
COPY --from=build /opt/deps /opt/deps
COPY --from=build /src/hello /usr/local/bin/hello
COPY src/greeting.txt /etc/greeting.txt
CMD ["hello"]
EOF

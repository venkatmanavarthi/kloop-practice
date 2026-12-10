set -e
cd "$LAB_DIR"
cat > app/Dockerfile <<'EOF'
FROM alpine:3.20 AS build
RUN apk add --no-cache gcc musl-dev
WORKDIR /src
# Source first, then the dependencies.
COPY src/ ./
COPY deps.txt install-deps.sh ./
RUN --mount=type=secret,id=registry_token ./install-deps.sh
RUN gcc -O2 -static -o hello hello.c

FROM alpine:3.20
COPY --from=build /opt/deps /opt/deps
COPY --from=build /src/hello /usr/local/bin/hello
COPY src/greeting.txt /etc/greeting.txt
# Stamp every image with the build it came from.
ARG BUILD_ID=dev
LABEL build-id=$BUILD_ID
CMD ["hello"]
EOF

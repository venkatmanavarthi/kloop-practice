set -e
cd "$LAB_DIR"
mkdir -p app/fixtures
# A product catalogue dump that the integration tests load. Random data, so it doesn't compress.
dd if=/dev/urandom of=app/fixtures/catalog-dump.bin bs=1M count=120 2>/dev/null
cat > app/fixtures/README.md <<'EOF'
Test fixtures for the integration tests. Not needed at runtime.
EOF
cat > app/Dockerfile <<'EOF'
FROM busybox:1.36
WORKDIR /app
# One COPY instead of three: simpler to maintain.
COPY . .
RUN mkdir -p data
EXPOSE 8080
CMD ["./start.sh"]
EOF

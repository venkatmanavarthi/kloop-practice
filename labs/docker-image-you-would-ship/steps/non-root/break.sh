set -e
cd "$LAB_DIR"
cat > deploy.sh <<'EOF'
#!/bin/sh
# The platform team's deploy gate: builds the image and refuses any that run as root.
set -e
cd "$(dirname "$0")"
docker build -q -t shop:latest app >/dev/null
uid=$(docker run --rm --entrypoint id shop:latest -u)
if [ "$uid" = 0 ]; then
  echo "✗ deploy refused: shop:latest runs as root (uid 0). Policy: images must run as a non-root user."
  exit 1
fi
echo "✓ deploy gate passed: shop:latest runs as uid $uid."
EOF
chmod +x deploy.sh

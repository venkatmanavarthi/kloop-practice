set -e
cd "$LAB_DIR"
cat > build.sh <<'EOF'
#!/bin/sh
# Builds the shop's image from the Dockerfile in this folder.
cd "$(dirname "$0")"
docker build -t shop:v2 .
EOF
chmod +x build.sh

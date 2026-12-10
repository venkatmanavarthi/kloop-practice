set -e
cd "$LAB_DIR"
mkdir -p hello
cat > hello/compose.yaml <<'EOF'
services:
  web:
    image: busybox:1.36
    command: ["httpd", "-f", "-p", "80", "-h", "/etc"]
    ports:
      - "8090:80"
EOF
(cd hello && docker compose up -d >/dev/null 2>&1)
sleep 1

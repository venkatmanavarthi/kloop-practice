set -e
cd "$LAB_DIR"
mkdir -p hello/site && echo '<h1>Hello from Compose</h1>' > hello/site/index.html
cat > hello/compose.yaml <<'EOF'
services:
  web:
    image: busybox:1.36
    command: ["httpd", "-f", "-p", "80", "-h", "/www"]
    ports:
      - "${WEB_PORT}:80"
    volumes:
      - ./site:/www:ro
EOF
(cd hello && docker compose up -d >/dev/null 2>&1)
sleep 1

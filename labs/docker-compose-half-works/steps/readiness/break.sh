set -e
cd "$LAB_DIR"
docker compose down --remove-orphans >/dev/null 2>&1 || true
cat > compose.yaml <<'EOF'
# The shop: a database, an API in front of it, and a website that calls the API.
services:
  db:
    build: ./db
    init: true

  api:
    build: ./api
    init: true
    env_file: api.env
    depends_on:
      - db

  web:
    build: ./web
    init: true
    ports:
      - "8080:80"
    depends_on:
      - api
EOF

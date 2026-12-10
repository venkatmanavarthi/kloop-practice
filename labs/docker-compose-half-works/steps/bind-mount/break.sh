set -e
cd "$LAB_DIR"
docker compose down --remove-orphans >/dev/null 2>&1 || true
cat > compose.yaml <<'EOF'
# The shop: a database, an API in front of it, and a website that calls the API.
services:
  db:
    build: ./db
    init: true
    healthcheck:
      test: ["CMD", "wget", "-q", "-O", "/dev/null", "http://localhost:5432/ready"]
      interval: 1s
      timeout: 2s
      retries: 30

  api:
    build: ./api
    init: true
    env_file: api.env
    depends_on:
      db:
        condition: service_healthy

  web:
    build: ./web
    init: true
    ports:
      - "8080:80"
    # Live-edit the site without rebuilding.
    volumes:
      - ./web/site:/www
    depends_on:
      - api
EOF

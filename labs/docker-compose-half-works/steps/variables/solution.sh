set -e
cd "$LAB_DIR"
sed -i 's/"8090:80"/"${WEB_PORT}:80"/' hello/compose.yaml
echo 'WEB_PORT=8091' > hello/.env
(cd hello && docker compose up -d >/dev/null 2>&1)
sleep 1

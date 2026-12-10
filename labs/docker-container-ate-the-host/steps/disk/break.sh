set -e
cd "$LAB_DIR"
cat > run.sh <<'EOF'
#!/bin/sh
# (Re)starts the shop's containers. Edit it, then run ./run.sh again.
docker rm -f worker api ticker >/dev/null 2>&1
docker run -d --name worker --memory 64m --memory-swap 64m --shm-size 256m -e BATCH_MB=32 shop-worker >/dev/null
docker run -d --name api --cpus 1 -p 8080:80 shop-api >/dev/null
docker run -d --name ticker --log-opt max-size=1m --log-opt max-file=3 shop-ticker >/dev/null
docker ps --format '{{.Names}}: {{.Status}}'
EOF
chmod +x run.sh
./run.sh >/dev/null
docker volume create shop-db >/dev/null
docker run --rm -v shop-db:/data busybox:1.36 sh -c 'printf "order 1: 3 apples\norder 2: 1 pear\n" > /data/orders.db'
mkdir -p /tmp/report && cd /tmp/report
printf 'FROM busybox:1.36\nARG V\nRUN head -c 30000000 /dev/urandom > /blob && echo $V > /version\n' > Dockerfile
for v in 1 2 3 4; do docker build -q --build-arg V=$v -t shop-report:latest . >/dev/null; done
for j in 1 2 3; do docker run --name "import-job-$j" -v /cache busybox:1.36 sh -c 'head -c 20000000 /dev/urandom > /cache/tmp; head -c 20000000 /dev/urandom > /scratch' >/dev/null; done

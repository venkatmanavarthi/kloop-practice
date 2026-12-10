#!/bin/sh
# Starts the shop's container from the image ./build.sh makes.
cd "$(dirname "$0")"
docker rm -f shop >/dev/null 2>&1
docker run -d --name shop -p 8080:80 shop:v2

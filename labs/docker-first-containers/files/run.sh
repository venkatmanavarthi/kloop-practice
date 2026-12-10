#!/bin/sh
# Starts the shop's web container. Edit it, then run ./run.sh again.
cd "$(dirname "$0")"
docker rm -f web >/dev/null 2>&1
docker run -d --name web -e SHOP_NAME="Corner Shop" shop-web

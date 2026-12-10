#!/bin/sh
# Builds the shop image, stamped with a unique build id, the way CI does.
set -e
cd "$(dirname "$0")"
docker build -t shop:latest --build-arg BUILD_ID="$(date +%s)-$RANDOM" --secret id=registry_token,src=app/.registry-token app

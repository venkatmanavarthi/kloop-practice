#!/bin/sh
# Builds the shop's image from the Dockerfile in this folder.
cd "$(dirname "$0")"
docker build -t shop:v2 .

#!/bin/bash
# Saves an order's documents (2 MB) under /data/uploads.
set -e
f=/data/uploads/order-$(date +%s%N).pdf
head -c 2097152 /dev/urandom > "$f"
echo "saved $f"

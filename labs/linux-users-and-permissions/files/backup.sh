#!/bin/bash
# The nightly backup. Runs as the backup user, and writes into /lab/backups.
set -e
tar -czf "/lab/backups/shop-$(date +%F-%H%M%S).tgz" -C /lab config
echo "backup written"

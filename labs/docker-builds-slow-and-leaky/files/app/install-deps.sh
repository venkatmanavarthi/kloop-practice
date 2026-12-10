#!/bin/sh
# Stands in for a real dependency install: slow, and it needs the private registry's token.
set -e
token=$(cat /run/secrets/registry_token 2>/dev/null || cat .registry-token 2>/dev/null || true)
if [ -z "$token" ]; then echo "install-deps: no registry token, can't log in" >&2; exit 1; fi
echo "install-deps: logged in, fetching $(wc -l < deps.txt) packages…"
sleep 8
mkdir -p /opt/deps
cp deps.txt /opt/deps/installed.txt

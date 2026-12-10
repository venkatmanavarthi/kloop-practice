set -e
cd "$LAB_DIR"
mkdir -p notes /tmp/img && rm -rf /tmp/img/*
docker save leaky-demo | tar -x -C /tmp/img
for l in /tmp/img/blobs/sha256/*; do
  if tar -tf "$l" 2>/dev/null | grep -qx 'password.txt'; then tar -xOf "$l" password.txt > notes/found.txt; fi
done
cat notes/found.txt

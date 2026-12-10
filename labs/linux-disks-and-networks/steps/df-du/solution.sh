set -e
cd "$LAB_DIR"
mkdir -p notes
du -s /data/* | sort -n | tail -n 1 | awk '{print $2}' > notes/biggest.txt

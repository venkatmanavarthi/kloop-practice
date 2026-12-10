set -e
cd "$LAB_DIR"
mkdir -p notes
cut -d' ' -f1 logs/access.log | sort | uniq -c | sort -rn | head -n 1 | awk '{print $2}' > notes/top-client.txt

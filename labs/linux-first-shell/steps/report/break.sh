set -e
cd "$LAB_DIR"
cat > report.sh <<'EOF'
#!/bin/bash
# The 3 addresses that sent the most requests, busiest first: "count address" per line.
cd "$(dirname "$0")"
cut -d' ' -f1 logs/access.log | uniq -c | sort -r | head -n 3
EOF
chmod +x report.sh

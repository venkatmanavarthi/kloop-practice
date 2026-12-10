set -e
cd "$LAB_DIR"
cat > report.sh <<'EOF'
#!/bin/bash
# The 3 addresses that sent the most requests, busiest first: "count address" per line.
cd "$(dirname "$0")"
cut -d' ' -f1 logs/access.log | sort | uniq -c | sort -rn | head -n 3
EOF

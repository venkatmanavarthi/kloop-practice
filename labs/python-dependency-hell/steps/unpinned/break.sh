set -e
cd "$LAB_DIR"
cat > requirements.txt <<'EOF'
# What the shop needs. Install with: pip install -r requirements.txt
shopkit==2.0
paylib==1.5
textfmt
colorlib==1.0
EOF

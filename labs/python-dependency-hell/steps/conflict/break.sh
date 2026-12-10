set -e
cd "$LAB_DIR"
cat > requirements.txt <<'EOF'
# What the shop needs. Install with: pip install -r requirements.txt
shopkit==2.0
paylib==1.4
textfmt==2.0
colorlib==1.0
EOF

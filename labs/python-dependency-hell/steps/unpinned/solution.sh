set -e
cd "$LAB_DIR"
cat > requirements.txt <<'EOF'
# What the shop needs. Install with: pip install -r requirements.txt
shopkit==2.0
paylib==1.5
textfmt>=2.0,<3
colorlib==1.0
EOF

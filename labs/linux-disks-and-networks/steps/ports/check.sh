cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
ss -ltnH | awk '{print $4}' | grep -qE '^(0\.0\.0\.0|\*|\[::\]):9000$' || fail "Nothing listens on port 9000 on every address. ss -ltn shows what listens."
echo "✓ Port 9000 is listening on every address."

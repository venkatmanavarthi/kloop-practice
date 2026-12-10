cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
[ -d archive/2026 ] || fail "There's no archive/2026 folder."
[ -f logs/app.log ] || fail "logs/app.log is gone: copy it, don't move it. (Reset the step to get it back.)"
cmp -s logs/app.log archive/2026/app.log || fail "archive/2026/app.log isn't a copy of logs/app.log."
echo "✓ Archived. ls -l archive/2026 shows it."

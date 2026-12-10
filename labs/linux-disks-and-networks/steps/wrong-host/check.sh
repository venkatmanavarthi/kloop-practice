cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
grep -q db.internal check-db.sh || fail "check-db.sh must still use the name db.internal."
out=$(./check-db.sh 2>&1) || fail "./check-db.sh says: $out. getent hosts db.internal shows where the name points."
echo "✓ db.internal points at this machine again, and the database is reachable."

cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
su shopapp -c 'cat /lab/config/db.env' >/dev/null 2>&1 || fail "shopapp can't read config/db.env any more; the app needs it."
for u in bob alice backup; do su $u -c 'cat /lab/config/db.env' >/dev/null 2>&1 && fail "$u can still read config/db.env."; done
echo "✓ Only shopapp (and root) can read the password."

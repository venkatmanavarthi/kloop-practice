cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
out=$(su backup -c /lab/backup.sh 2>&1) || fail "The backup still fails: $out"
ls backups/*.tgz >/dev/null 2>&1 || fail "No backup was written into backups/."
m=$(stat -c '%a' backups)
[ $(( 0$m & 2 )) = 0 ] || fail "backups/ is writable by everyone ($m). Only the backup user needs to write there."
echo "✓ The backup user can write its backups, and only it."

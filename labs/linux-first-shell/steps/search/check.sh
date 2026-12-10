cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
want=$(grep -c ERROR logs/app.log)
got=$(tr -d ' \n' < notes/errors.txt 2>/dev/null)
[ -n "$got" ] || fail "notes/errors.txt is empty."
[ "$got" = "$(echo "$want" | tr -d ' \n')" ] || fail "notes/errors.txt says $got; that's not the number of ERROR lines."
b=$(tr -d ' \n' < notes/backup.txt 2>/dev/null)
case "$b" in */config/old/2025/settings.conf.bak|config/old/2025/settings.conf.bak) ;; *) fail "notes/backup.txt (${b:-empty}) isn't the backup's path. find config -name '*.bak'" ;; esac
echo "✓ Found both."

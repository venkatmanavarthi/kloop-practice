cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
n=$(tr -s ' ' < notes/nightly.txt 2>/dev/null | sed 's/^ //; s/ $//')
q=$(tr -s ' ' < notes/quarter-hour.txt 2>/dev/null | sed 's/^ //; s/ $//')
[ "$n" = "30 2 * * *" ] || fail "notes/nightly.txt ($n) isn't 02:30 every day."
case "$q" in "*/15 * * * *"|"0,15,30,45 * * * *") ;; *) fail "notes/quarter-hour.txt ($q) isn't every 15 minutes." ;; esac
echo "✓ Both schedules are right."

cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
want=$(du -s /data/* | sort -n | tail -n 1 | awk '{print $2}')
got=$(tr -d ' \n' < notes/biggest.txt 2>/dev/null)
[ -n "$got" ] || fail "notes/biggest.txt is empty."
[ "$got" = "$want" ] || [ "/data/$got" = "$want" ] || fail "notes/biggest.txt says $got; du says otherwise."
echo "✓ $want is the biggest."

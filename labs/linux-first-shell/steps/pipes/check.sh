cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
want=$(cut -d' ' -f1 logs/access.log | sort | uniq -c | sort -rn | head -n 1 | awk '{print $2}')
got=$(tr -d ' \n' < notes/top-client.txt 2>/dev/null)
[ -n "$got" ] || fail "notes/top-client.txt is empty."
[ "$got" = "$(echo "$want" | tr -d ' \n')" ] || fail "notes/top-client.txt says $got; that's not the busiest client."
echo "✓ That's the busiest client."

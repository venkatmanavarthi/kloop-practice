cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
want=$(pgrep -of '[h]ttpd -f -p 8080')
got=$(tr -d ' \n' < notes/web-pid.txt 2>/dev/null)
[ -n "$got" ] || fail "notes/web-pid.txt is empty."
[ "$got" = "$(echo "$want" | tr -d ' \n')" ] || fail "notes/web-pid.txt says $got; that's not the web server's PID."
echo "✓ That's the web server."

cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
want=$(cut -d' ' -f1 logs/access.log | sort | uniq -c | sort -rn | head -n 3 | awk '{print $1, $2}')
got=$(./report.sh 2>&1 | awk '{print $1, $2}')
[ "$got" = "$want" ] || fail "./report.sh prints:
$got
It should be the 3 busiest clients with their request counts, busiest first."
echo "✓ The report counts every request and puts the busiest first."

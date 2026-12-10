cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
su bob -c 'echo "- note from bob" >> /lab/team/plan.txt' 2>/dev/null || fail "bob still can't edit team/plan.txt."
su alice -c 'touch /lab/team/.probe' 2>/dev/null || fail "alice can't create files in team/."
g=$(stat -c %G team/.probe); rm -f team/.probe
[ "$g" = shop ] || fail "New files in team/ belong to group $g, not shop."
[ $(( 0$(stat -c %a team) & 7 )) = 0 ] || fail "team/ is open to others: the team folder is for the team."
echo "✓ The team can edit plan.txt, and new files in team/ belong to shop."

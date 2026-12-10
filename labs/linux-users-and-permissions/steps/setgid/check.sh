cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
[ -d shared ] || fail "There's no shared folder."
m=$(stat -c '%a %G' shared)
[ "$m" = "2770 shop" ] || fail "shared/ is $m; it should be 2770 shop (setgid, rwx for owner and group, nothing for others)."
su alice -c 'touch /lab/shared/.probe' || fail "alice can't create files in shared/."
[ "$(stat -c %G shared/.probe)" = shop ] || fail "A new file in shared/ doesn't get the shop group."
rm -f shared/.probe
echo "✓ shared/ is a team folder: new files belong to shop."

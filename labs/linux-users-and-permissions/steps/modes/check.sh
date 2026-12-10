cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
m=$(stat -c '%a %G' deploy.sh)
case "$m" in "750 shop"|"770 shop"|"550 shop") ;; *) fail "deploy.sh is $m: it should belong to group shop, and others should have no access." ;; esac
su alice -c /lab/deploy.sh >/dev/null 2>&1 || fail "alice can't run deploy.sh."
su backup -c /lab/deploy.sh >/dev/null 2>&1 && fail "backup can run deploy.sh, but isn't in the shop team."
echo "✓ The shop team can deploy; nobody else can."

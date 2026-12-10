cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
got=$(tr -d ' \n' < notes/fqdn.txt 2>/dev/null | sed 's/\.$//')
[ "$got" = catalog.catalog.svc.cluster.local ] || fail "notes/fqdn.txt says ${got:-nothing}; the full name is <service>.<namespace>.svc.cluster.local."
echo "✓ From any namespace, catalog.catalog.svc.cluster.local reaches the catalog."

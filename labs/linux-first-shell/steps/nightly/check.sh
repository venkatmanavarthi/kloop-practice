cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
rm -rf backups
out=$(cd / && env -i /bin/bash /lab/nightly.sh 2>&1) || fail "From an empty environment, nightly.sh fails: $out"
ls backups/*.tgz >/dev/null 2>&1 || fail "nightly.sh ran, but wrote no backup into backups/."
echo "✓ The backup runs without depending on your shell's settings."

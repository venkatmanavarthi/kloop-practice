cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
[ -x demo-venv/bin/python ] || fail "There's no demo-venv/bin/python. Create it with python3 -m venv demo-venv."
p=$(demo-venv/bin/python -c 'import sys; print(sys.prefix)' 2>&1) || fail "demo-venv/bin/python doesn't run: $p"
case "$p" in */demo-venv) ;; *) fail "demo-venv/bin/python uses $p, not the venv." ;; esac
echo "✓ demo-venv is a working virtual environment."

cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
[ -x learn-venv/bin/pip ] || fail "There's no learn-venv. Create it with python -m venv learn-venv."
v=$(learn-venv/bin/pip show textfmt 2>/dev/null | sed -n 's/^Version: //p')
[ "$v" = 2.0 ] || fail "learn-venv has textfmt ${v:-not installed}, not 2.0."
learn-venv/bin/pip show colorlib >/dev/null 2>&1 || fail "colorlib isn't installed in learn-venv."
echo "✓ pip installed textfmt 2.0 and the colorlib it requires."

cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
rm -rf /tmp/ci && python -m venv /tmp/ci
if ! out=$(/tmp/ci/bin/pip install -q -r requirements.txt 2>&1); then
  echo "✗ A fresh pip install -r requirements.txt fails:"; echo "$out" | grep -vE '^\s*$|notice' | tail -n 8; exit 1
fi
if ! run=$(cd /tmp && /tmp/ci/bin/python -I "$LAB_DIR/app.py" 2>&1); then
  echo "✗ It installs, but python app.py fails:"; echo "$run" | tail -n 3; exit 1
fi
case "$run" in *'Total: $2.00'*'charged 200 cents'*) ;; *) fail "python app.py prints: $run" ;; esac
grep -qE '^textfmt *$' requirements.txt && fail "textfmt is still unpinned."
echo "✓ Fresh installs get a textfmt the app works with."

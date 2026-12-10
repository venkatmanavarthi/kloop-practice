cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
grep -q 'demo-pass-4417' notes/found.txt 2>/dev/null || fail "notes/found.txt doesn't hold the deleted file's password."
echo "✓ A file deleted in a later layer was still in the image. The next step's token leak works the same way."

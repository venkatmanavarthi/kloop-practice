cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
sleep 2
pgrep -f '[t]humb-supervisor' >/dev/null && pgrep -f '/lab/bin/[t]humbnailer' >/dev/null && fail "Something is still burning CPU. Look at top."
pgrep -f '[t]humb-supervisor' >/dev/null && fail "The CPU hog keeps coming back: something starts it again. Look at its parent (ps -ef --forest)."
pgrep -f '/lab/bin/[t]humbnailer' >/dev/null && fail "Something is still burning CPU. Look at top."
curl -s -m 3 localhost:8080/ | grep -q Welcome || fail "The website isn't answering any more: leave web running."
echo "✓ The CPU hog and the supervisor that restarted it are gone."

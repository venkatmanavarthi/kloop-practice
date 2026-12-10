cd "$LAB_DIR"
fail() { echo "✗ $1"; exit 1; }
[ -s notes/largest.txt ] || fail "notes/largest.txt is empty."
want=$(docker history --no-trunc --human=false --format '{{.Size}}\t{{.CreatedBy}}' shop:latest | sort -n | tail -n 1 | cut -f2-)
got=$(head -n 1 notes/largest.txt | sed 's/^[[:space:]]*//; s/[[:space:]]*$//')
[ ${#got} -ge 8 ] || fail "notes/largest.txt is too short to name an instruction."
case "$want" in *"$got"*) ;; *) case "$got" in *"$want"*) ;; *) fail "That's not the largest layer. Sort docker history by size." ;; esac ;; esac
echo "✓ The largest layer comes from: $want"

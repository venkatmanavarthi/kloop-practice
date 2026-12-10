set -e
cd "$LAB_DIR"
mkdir -p notes
echo '30 2 * * *' > notes/nightly.txt
echo '*/15 * * * *' > notes/quarter-hour.txt

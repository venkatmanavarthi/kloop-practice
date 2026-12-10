set -e
cd "$LAB_DIR"
mkdir -p notes
grep -c ERROR logs/app.log > notes/errors.txt
find . -name '*.bak' > notes/backup.txt

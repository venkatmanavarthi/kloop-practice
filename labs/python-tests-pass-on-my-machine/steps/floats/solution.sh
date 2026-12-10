set -e
cd "$LAB_DIR"
mkdir -p notes
python3 -c "print(0.1 + 0.2)" > notes/float.txt

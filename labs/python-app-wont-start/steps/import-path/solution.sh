set -e
cd "$LAB_DIR"
mkdir -p notes
python3 -c "import json; print(json.__file__)" > notes/json-path.txt

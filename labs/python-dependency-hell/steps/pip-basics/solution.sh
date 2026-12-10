set -e
cd "$LAB_DIR"
python -m venv learn-venv
learn-venv/bin/pip install -q textfmt==2.0

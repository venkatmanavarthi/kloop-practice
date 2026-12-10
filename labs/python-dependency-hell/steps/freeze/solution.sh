set -e
cd "$LAB_DIR"
mkdir -p notes
[ -x learn-venv/bin/pip ] || { python -m venv learn-venv && learn-venv/bin/pip install -q textfmt==2.0; }
learn-venv/bin/pip freeze > notes/learn-lock.txt

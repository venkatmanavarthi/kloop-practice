set -e
cd "$LAB_DIR"
grep -q '/lab/bin' ~/.bashrc || echo 'export PATH="$PATH:/lab/bin"' >> ~/.bashrc

set -e
cd "$LAB_DIR"
mkdir -p notes
pgrep -of '[h]ttpd -f -p 8080' > notes/web-pid.txt

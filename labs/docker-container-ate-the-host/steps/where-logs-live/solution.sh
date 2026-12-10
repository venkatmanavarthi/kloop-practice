set -e
cd "$LAB_DIR"
mkdir -p notes
docker inspect -f "{{.LogPath}}" worker > notes/logpath.txt

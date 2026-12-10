set -e
cd "$LAB_DIR"
mkdir -p notes
docker history --no-trunc --human=false --format "{{.Size}}	{{.CreatedBy}}" shop:latest | sort -n | tail -n 1 | cut -f2- > notes/largest.txt

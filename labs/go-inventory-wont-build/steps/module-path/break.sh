set -e
cd "$LAB_DIR"
sed -i 's#^module .*#module github.com/acme-retail/inventory#' go.mod

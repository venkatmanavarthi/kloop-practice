set -e
cd "$LAB_DIR"
sed -i 's#^shopctl backup#/lab/bin/shopctl backup#' nightly.sh

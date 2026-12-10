set -e
cd "$LAB_DIR"
mkdir -p backups && chown root:root backups && chmod 755 backups
rm -f backups/*.tgz

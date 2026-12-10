set -e
cd "$LAB_DIR"
chown root:shopapp config/db.env && chmod 640 config/db.env

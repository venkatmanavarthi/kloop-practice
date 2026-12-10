set -e
cd "$LAB_DIR"
getent group shop >/dev/null || groupadd shop
usermod -aG shop alice
usermod -aG shop bob

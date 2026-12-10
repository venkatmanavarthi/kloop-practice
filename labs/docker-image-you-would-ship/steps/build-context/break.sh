set -e
cd "$LAB_DIR"
cat > app/.dockerignore <<'EOF'
# Keep local junk out of the build context.
.git
*.log
*.env
config
EOF

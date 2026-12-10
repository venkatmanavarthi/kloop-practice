set -e
cd "$LAB_DIR"
cat > nightly.sh <<'EOF'
#!/bin/bash
# Run every night by the scheduler, which starts it with a nearly empty environment.
set -e
shopctl backup
EOF
chmod +x nightly.sh
rm -rf backups

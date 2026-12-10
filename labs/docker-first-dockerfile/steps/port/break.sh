set -e
cd "$LAB_DIR"
cat > Dockerfile <<'EOF'
# The shop's website: static pages served by BusyBox's small web server.
FROM busybox:1.36
# Copy the site into the image.
COPY public/ /www/
# The server listens on this port inside the container.
EXPOSE 80
# The command the container runs.
CMD ["httpd", "-f", "-p", "8080", "-h", "/www"]
EOF

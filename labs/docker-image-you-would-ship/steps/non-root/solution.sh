cd "$LAB_DIR"
cat > app/Dockerfile <<'EOF'
FROM busybox:1.36
RUN addgroup -S app && adduser -S -G app app
WORKDIR /app
COPY . .
# The app writes its start log here, so the app user must own it.
RUN mkdir -p data && chown app:app data
USER app
EXPOSE 8080
CMD ["./start.sh"]
EOF

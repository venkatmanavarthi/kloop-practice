set -e
cd "$LAB_DIR"
mkdir -p stages
cat > stages/Dockerfile <<'EOF'
FROM busybox:1.36 AS build
RUN mkdir /out && echo "built in a build stage" > /out/result.txt

FROM busybox:1.36
COPY --from=build /out/result.txt /result.txt
CMD ["cat", "/result.txt"]
EOF
docker build -q -t stages:1 stages >/dev/null

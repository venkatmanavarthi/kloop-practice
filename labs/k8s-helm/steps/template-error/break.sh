set -e
cd "$LAB_DIR"
sed -i 's/^version: 1.0.0$/version: 1.1.0/' charts/shop/Chart.yaml
sed -i 's|^          volumeMounts: \[{name: config, mountPath: /config}\]$|&\n          resources:\n          {{- toYaml .Values.resources \| nindent 8 }}|' charts/shop/templates/deployment.yaml

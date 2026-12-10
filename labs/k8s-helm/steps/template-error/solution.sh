set -e
cd "$LAB_DIR"
sed -i 's/toYaml .Values.resources | nindent 8/toYaml .Values.resources | nindent 12/' charts/shop/templates/deployment.yaml
helm upgrade shop charts/shop -n shop -f values-prod.yaml >/dev/null
kubectl -n shop rollout status deploy/shop-web --timeout=120s >/dev/null

set -e
cd "$LAB_DIR"
sed -i 's/ingressClassName: nginx/ingressClassName: traefik/' k8s/api-ingress.yaml
kubectl apply -f k8s/api-ingress.yaml >/dev/null

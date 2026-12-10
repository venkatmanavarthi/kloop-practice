set -e
cd "$LAB_DIR"
cat > k8s/web-service.yaml <<'EOF'
# Gives the web pods one stable name and address: http://web inside the namespace.
apiVersion: v1
kind: Service
metadata:
  name: web
  namespace: shop
spec:
  selector: {app: web}
  ports:
    - port: 80
      targetPort: 8080
EOF
kubectl apply -f k8s/web-service.yaml >/dev/null

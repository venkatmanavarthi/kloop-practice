set -e
cd "$LAB_DIR"
cat > k8s/reviews-grant.yaml <<'YAML'
apiVersion: gateway.networking.k8s.io/v1beta1
kind: ReferenceGrant
metadata:
  name: shop-routes
  namespace: reviews
spec:
  from:
    - {group: gateway.networking.k8s.io, kind: HTTPRoute, namespace: shop}
  to:
    - {group: "", kind: Service}
YAML
kubectl apply -f k8s/reviews-grant.yaml >/dev/null

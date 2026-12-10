set -e
cd "$LAB_DIR"
awk '{print} /^      labels: \{app: pricing\}$/{p=1} p && /^    spec:$/{print "      securityContext: {runAsNonRoot: true}"; p=0}' k8s/pricing.yaml > /tmp/pricing.yaml && mv /tmp/pricing.yaml k8s/pricing.yaml
kubectl apply -f k8s/pricing.yaml >/dev/null
kubectl -n shop rollout status deploy/pricing --timeout=120s >/dev/null
i=0; while [ "$(kubectl -n shop get pods -l app=pricing --no-headers | wc -l)" -gt 1 ]; do i=$((i + 1)); [ $i -gt 30 ] && break; sleep 1; done

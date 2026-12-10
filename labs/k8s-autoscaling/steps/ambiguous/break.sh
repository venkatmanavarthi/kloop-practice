set -e
cd "$LAB_DIR"
cat > k8s/api-memory-hpa.yaml <<'YAML'
# Also scale the api on memory.
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata:
  name: api-memory
  namespace: shop
spec:
  scaleTargetRef: {apiVersion: apps/v1, kind: Deployment, name: api}
  minReplicas: 1
  maxReplicas: 4
  metrics:
    - type: Resource
      resource:
        name: memory
        target: {type: Utilization, averageUtilization: 80}
YAML
kubectl apply -f k8s/api-memory-hpa.yaml >/dev/null
# Wait until the controller has noticed, so the learner sees it.
i=0; until kubectl -n shop get hpa api -o jsonpath='{.status.conditions[?(@.type=="ScalingActive")].reason}' | grep -q Ambiguous; do i=$((i + 1)); [ $i -gt 30 ] && break; sleep 2; done

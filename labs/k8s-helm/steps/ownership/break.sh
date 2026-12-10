set -e
cd "$LAB_DIR"
kubectl -n shop create configmap shop-flags --from-literal=checkout_v2=off >/dev/null
sed -i 's/^version: 1.1.0$/version: 1.2.0/' charts/shop/Chart.yaml
cat >> charts/shop/values.yaml <<'YAML'
flags:
  checkout_v2: "off"
YAML
cat > charts/shop/templates/flags.yaml <<'YAML'
apiVersion: v1
kind: ConfigMap
metadata:
  name: {{ .Release.Name }}-flags
  labels:
    {{- include "shop.labels" . | nindent 4 }}
data:
  {{- toYaml .Values.flags | nindent 2 }}
YAML
mkdir -p /var/lib/lab
kubectl -n shop get cm shop-flags -o jsonpath='{.metadata.uid}' > /var/lib/lab/flags-uid

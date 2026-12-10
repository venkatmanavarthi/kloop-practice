set -e
cd "$LAB_DIR"
kubectl -n shop delete jobs -l batch.kubernetes.io/cronjob-name=report --ignore-not-found >/dev/null 2>&1 || true
cat > k8s/report.yaml <<'EOF'
# The nightly sales report, at 02:00.
apiVersion: batch/v1
kind: CronJob
metadata:
  name: report
  namespace: shop
spec:
  schedule: "0 2 * * *"
  successfulJobsHistoryLimit: 3
  failedJobsHistoryLimit: 1
  jobTemplate:
    spec:
      backoffLimit: 0
      template:
        spec:
          restartPolicy: Never
          containers:
            - name: report
              image: busybox:1.36-musl
              command: ["sh", "-c"]
              args:
                - |
                  if [ -z "$OUTPUT_DIR" ]; then echo "report: OUTPUT_DIR is not set" >&2; exit 1; fi
                  mkdir -p "$OUTPUT_DIR" && echo "sales: 1,204 orders" > "$OUTPUT_DIR/sales.txt"
                  echo "report: written to $OUTPUT_DIR/sales.txt"
EOF
kubectl apply -f k8s/report.yaml >/dev/null

set -e
cd "$LAB_DIR"
p=$(kubectl -n shop get pods -l app=pricing --field-selector=status.phase=Running -o jsonpath='{.items[0].metadata.name}')
printf 'securityContext:\n  runAsUser: 65532\n' > /tmp/debug-as-app.yaml
kubectl -n shop debug "$p" --image=busybox:1.36-musl --target=pricing --container=look-as-app --profile=general --custom=/tmp/debug-as-app.yaml -- sleep 3600 >/dev/null 2>&1
i=0; until kubectl -n shop exec "$p" -c look-as-app -- true 2>/dev/null; do i=$((i + 1)); [ $i -gt 30 ] && exit 1; sleep 1; done
kubectl -n shop exec "$p" -c look-as-app -- cat /proc/1/root/run/pricing/token > notes/token.txt

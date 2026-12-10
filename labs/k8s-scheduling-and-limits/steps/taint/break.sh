set -e
cd "$LAB_DIR"
kubectl taint nodes --all dedicated=batch:NoSchedule --overwrite >/dev/null
sleep 1
kubectl -n shop rollout restart deploy/report >/dev/null

# Processes batches of BATCH_MB megabytes, staged in shared memory (/dev/shm).
n=0
while :; do
  n=$((n + 1))
  dd if=/dev/zero of=/dev/shm/batch bs=1M count="$BATCH_MB" 2>/dev/null
  rc=$?
  if [ "$rc" -ne 0 ]; then echo "worker: batch $n died (exit $rc)"; exit "$rc"; fi
  rm -f /dev/shm/batch
  echo "worker: batch $n done ($BATCH_MB MB)"
  sleep 2
done

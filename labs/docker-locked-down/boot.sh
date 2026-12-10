# A Docker daemon of the lab's own, inside its container. Runs on every start; quick if it's up.
docker info >/dev/null 2>&1 && exit 0
rm -f /var/run/docker.pid /var/run/docker/containerd/containerd.pid
# The image's dind script sets up cgroups so containers can run inside this one.
(dind dockerd >/var/log/dockerd.log 2>&1 </dev/null &)
i=0
until docker info >/dev/null 2>&1; do
  i=$((i + 1))
  if [ $i -gt 60 ]; then echo "dockerd didn't start:"; tail -n 20 /var/log/dockerd.log; exit 1; fi
  sleep 1
done
# Like a host coming back up: start the shop again.
if [ -x /lab/run.sh ]; then (cd /lab && ./run.sh >/dev/null 2>&1) || true; fi

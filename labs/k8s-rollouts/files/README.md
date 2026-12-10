# Rolling out the api

    kubectl -n shop get pods -w                      # watch pods come and go (Ctrl-C to stop)
    kubectl -n shop describe pod -l app=api          # probes and events
    kubectl -n shop rollout restart deploy/api       # redeploy the same version
    kubectl -n shop rollout status deploy/api
    kubectl -n shop rollout history deploy/api
    kubectl -n shop rollout undo deploy/api

Watch traffic during a deploy, from inside the cluster:

    kubectl -n shop exec deploy/toolbox -- sh -c 'while :; do wget -qO- -T 1 http://api:8080/version.json || echo FAILED; sleep 0.3; done'

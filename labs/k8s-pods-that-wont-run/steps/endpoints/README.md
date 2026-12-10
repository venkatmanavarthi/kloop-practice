# Who gets traffic

A Service sends traffic only to pods that are **Ready**. Its current list of ready pod addresses is its **endpoints**. A pod that's running but not ready (the `READY` column shows `0/1`) is left out, which is what a **readinessProbe** is for: no traffic until the app can take it.

    kubectl -n shop get endpoints web
    kubectl -n shop get pods -l app=web -o wide          # compare the IPs
    kubectl -n shop describe pod <web pod> | grep -A 3 Readiness

## Your task

Write the number of addresses behind the `web` Service right now into `notes/web-endpoints.txt`.

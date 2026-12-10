# Endpoints, but connection refused

Someone "standardised the ports". Now the Service has endpoints again, but calls still fail with `Connection refused`.

A Service has two ports. **`port`** is what clients connect to on the Service's address. **`targetPort`** is where traffic is sent on each pod. If `targetPort` doesn't match the port the container actually listens on, every connection lands on a closed port.

## Your task

1. `kubectl -n catalog get endpoints catalog`: look at the port in the endpoints.
2. Find which port the catalog container really listens on (the manifest, or `kubectl -n catalog exec deploy/catalog -- netstat -tln`).
3. Fix the Service so the storefront reads the catalog again. Clients should keep calling it on port 80.

# A Service with no endpoints

After a "label cleanup", the storefront can't reach the catalog any more. The catalog pods are up and ready, and the Service exists. Yet calls to it fail.

A Service doesn't know about Deployments. It forwards to **any ready pod whose labels match its selector**, and the matching pods' addresses are its **endpoints**. A selector that matches nothing gives a Service with no endpoints, and connections to it are refused.

## Your task

1. Try it: `kubectl -n web exec deploy/frontend -- sh -c 'wget -qO- -T 3 "$CATALOG_URL"'`.
2. `kubectl -n catalog get endpoints catalog`, then compare `kubectl -n catalog get svc catalog -o wide` with `kubectl -n catalog get pods --show-labels`.
3. Make the Service select the catalog pods, and apply.

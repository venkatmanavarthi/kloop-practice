# coffee shop on Kubernetes

Three namespaces:

- `catalog`: the catalog API (`deploy/catalog`, Service `catalog`)
- `web`: the storefront (`deploy/frontend`), which reads the catalog from `$CATALOG_URL`
- `tools`: a debugging pod (`deploy/debug`)

The manifests are in `k8s/`:

    kubectl apply -f k8s/

What the storefront sees:

    kubectl -n web exec deploy/frontend -- sh -c 'wget -qO- -T 3 "$CATALOG_URL"'

# Can't resolve "catalog"

The storefront's config was "simplified" to `CATALOG_URL=http://catalog/items.json`. Now it fails with `bad address 'catalog'`, even though the Service is fine.

Inside a pod, a short name like `catalog` is looked up in the pod's **own namespace** first. Each Service gets a DNS name of the form `<service>.<namespace>.svc.cluster.local`, so reaching a Service in another namespace means naming that namespace.

A second trap: environment variables from a ConfigMap (`envFrom`) are read **when the container starts**. Changing the ConfigMap doesn't change pods that are already running.

## Your task

1. Check what the storefront's pod really has: `kubectl -n web exec deploy/frontend -- printenv CATALOG_URL`.
2. Look up names from inside it: `kubectl -n web exec deploy/frontend -- nslookup catalog`, then try with the namespace added.
3. Fix the URL in `k8s/frontend.yaml`, apply it, and make sure the running storefront actually uses it.

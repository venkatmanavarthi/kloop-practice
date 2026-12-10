# Zero trust, zero traffic

A security review asked for "zero trust" in the `catalog` namespace, so someone applied `k8s/netpol.yaml`: a default-deny policy for incoming traffic. It works: now **nothing** can reach the catalog, the storefront included.

A **NetworkPolicy** selects pods and lists the traffic they may receive. Once any policy selects a pod for ingress, everything not explicitly allowed is dropped. Policies add up: an allow rule beside a deny-all opens exactly what it names.

## Your task

Keep the default deny. Add a policy so that:

- the storefront (`app=frontend` in namespace `web`) can call the catalog again, and
- everything else stays blocked, including the debug pod in `tools`.

Test both sides:

    kubectl -n web exec deploy/frontend -- sh -c 'wget -qO- -T 3 "$CATALOG_URL"'
    kubectl -n tools exec deploy/debug -- wget -qO- -T 3 http://catalog.catalog.svc.cluster.local/items.json

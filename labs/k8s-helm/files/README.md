# Shipping with Helm

`charts/shop` is the shop's chart: a storefront that serves a banner from a ConfigMap.
`values-prod.yaml` holds production's settings. Deploy with `helm`, not `kubectl apply`.

    helm -n shop list                       # releases: revision, status, chart version
    helm -n shop history shop               # every revision, and what happened to it
    helm -n shop get values shop            # the values the current revision was given
    helm -n shop get manifest shop          # what Helm applied
    helm template shop charts/shop -f values-prod.yaml --debug   # render without applying
    kubectl -n shop get deploy,pods,cm

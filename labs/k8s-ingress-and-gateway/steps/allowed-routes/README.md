# Route not accepted

The orders team runs its own service in its own namespace, `orders`, and wants it on the shop's
Gateway as `orders.shop.example`. They applied their HTTPRoute (`k8s/orders.yaml`). The edge still
answers 404.

A Gateway's owner decides who may attach routes to each listener, with `allowedRoutes`:

    listeners:
      - name: web
        protocol: HTTP
        port: 8000
        allowedRoutes:
          namespaces:
            from: Same          # the default: only routes in the Gateway's own namespace
            # from: All         # any namespace
            # from: Selector    # namespaces whose labels match
            # selector: {matchLabels: {some-label: some-value}}

`from: All` lets **any** namespace publish on your hostnames, including one that claims
`www.shop.example`.

## Your task

1. `kubectl -n orders describe httproute orders`. Read its conditions.
2. Let routes from `orders` attach to the shop Gateway without letting every namespace in.
   `www.shop.example` must keep working.

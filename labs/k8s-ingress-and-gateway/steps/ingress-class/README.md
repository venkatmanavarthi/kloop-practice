# Applied, but the edge says 404

The mobile app talks to `api.shop.example`. Its Ingress was copied from the old cluster and applied
without an error, but `./edge api.shop.example /api/orders` gets a 404.

A cluster can run several Ingress controllers: each Ingress names the one that should serve it in
`ingressClassName`, and every controller ignores Ingresses meant for another. One **IngressClass**
can be marked the default, for Ingresses that name none. An Ingress that names a class nobody
runs is accepted by the API server and served by no one: its ADDRESS stays empty.

## Your task

1. `kubectl -n shop get ingress` and `kubectl get ingressclass`.
2. Get `api.shop.example/api/orders` to the api through the `api` Ingress.

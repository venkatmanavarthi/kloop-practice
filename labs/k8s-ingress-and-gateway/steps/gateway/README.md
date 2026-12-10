# Gateways and HTTPRoutes

The **Gateway API** is the successor to Ingress. It splits the job by role:

- a **GatewayClass** is a kind of edge (here `traefik`), installed by the platform team;
- a **Gateway** is one edge: which **listeners** (protocol, port, hostname) it opens, and which
  namespaces may attach routes to them;
- an **HTTPRoute**, written by an app team, attaches to a Gateway with `parentRefs` and routes
  hostnames and paths to Services with `backendRefs`.

On this cluster Traefik's HTTP entry point listens on **8000** inside the cluster (its Service
publishes it on 80), so an HTTP listener uses `port: 8000`.

    apiVersion: gateway.networking.k8s.io/v1
    kind: Gateway
    metadata: {name: example, namespace: shop}
    spec:
      gatewayClassName: traefik
      listeners:
        - {name: web, protocol: HTTP, port: 8000}
    ---
    apiVersion: gateway.networking.k8s.io/v1
    kind: HTTPRoute
    metadata: {name: example, namespace: shop}
    spec:
      parentRefs: [{name: example}]
      hostnames: ["example.com"]
      rules:
        - backendRefs: [{name: some-service, port: 80}]

Every route reports back in its status: `kubectl describe httproute` shows **Accepted** (the
Gateway took it) and **ResolvedRefs** (its backends exist and may be used).

## Your task

The shop is moving to the Gateway API, starting with its new host `www.shop.example`. In
`k8s/gateway.yaml`, create a Gateway `shop` in `shop` and an HTTPRoute `www` that sends
`www.shop.example` to the `web` Service. `./edge www.shop.example /` should show the storefront.

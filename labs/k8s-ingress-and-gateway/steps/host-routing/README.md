# Route a host to a Service

A Service gives pods one address **inside** the cluster. To reach them from outside, an **Ingress
controller** (here, Traefik) listens at the edge and forwards each request by its `Host` header and
path, following **Ingress** objects:

    apiVersion: networking.k8s.io/v1
    kind: Ingress
    metadata: {name: example, namespace: shop}
    spec:
      rules:
        - host: example.com
          http:
            paths:
              - path: /
                pathType: Prefix
                backend:
                  service: {name: some-service, port: {number: 80}}

Requests for a host no Ingress mentions get the controller's own **404**. Try `./edge shop.example /` now.

## Your task

Write an Ingress named `shop` (in `k8s/ingress.yaml`) that sends every path on `shop.example` to the
`web` Service, and apply it. `./edge shop.example /` should show the storefront.

# 500 on /reviews

Product reviews are a separate service, owned by another team, in the `reviews` namespace. The
shop added a rule to its `www` route (now in `k8s/www-route.yaml`) that sends `/reviews` there. `./edge www.shop.example /reviews/`
answers **500**.

An HTTPRoute may send traffic to a Service in **another** namespace only if that namespace agrees,
with a **ReferenceGrant**: an object in the *target* namespace that says which kinds of objects,
from which namespaces, may refer to which of its objects. Without it, anyone who can write a route
could expose another team's internal Service. The route is still Accepted; its **ResolvedRefs**
condition says why traffic can't go through.

    apiVersion: gateway.networking.k8s.io/v1beta1
    kind: ReferenceGrant
    metadata: {name: example, namespace: target-namespace}
    spec:
      from: [{group: gateway.networking.k8s.io, kind: HTTPRoute, namespace: source-namespace}]
      to: [{group: "", kind: Service}]

## Your task

Let the shop's routes reach the reviews Service, with the Service staying where it is.

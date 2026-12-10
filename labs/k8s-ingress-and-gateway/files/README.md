# Traffic from outside: Ingress and Gateway API

Traefik is this cluster's edge: it answers on port 80 and routes by host and path, following
Ingress objects and Gateway API routes. `./edge HOST [PATH]` sends a request to it as a browser
asking for that host would, and prints the status line and the body.

    ./edge shop.example /
    kubectl -n shop get ingress,svc,endpoints
    kubectl get ingressclass,gatewayclass
    kubectl get gateway,httproute -A
    kubectl -n shop describe httproute www          # Conditions: Accepted, ResolvedRefs
    kubectl -n kube-system logs deploy/traefik --tail=20

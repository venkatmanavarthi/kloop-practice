# Every deploy drops to one pod

CI deploys the api with `kubectl apply -f k8s/api.yaml`. Every time it does, errors spike: the api
falls back to one pod, then climbs back up over the next minute. A deploy just went out.

`kubectl apply` makes the live object match the file, field by field. Whoever writes a field last
wins, so a Deployment's `spec.replicas` can have two owners: the manifest, and the HPA. The HPA
corrects the count within seconds, but until it does, one pod takes all the traffic.

Careful when you remove a field from a manifest you've applied before: `kubectl apply` remembers
what it last applied, sees the field gone, and deletes it from the live object, which resets
`replicas` to 1 one last time. The HPA scales it back up.

## Your task

Make deploying the api leave its replica count alone. Keep the HPA.

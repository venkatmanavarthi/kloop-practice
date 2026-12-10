# Running, but never Ready

The web Deployment got a readiness probe "so we stop sending traffic to broken pods". Now `deploy/web` never finishes rolling out. Its pods are `Running` but show `0/1` ready, and the `web` Service sends traffic nowhere.

A **readiness probe** decides whether a pod receives traffic. Until it passes, the pod isn't added to the Service's **endpoints**. A probe aimed at the wrong place keeps a perfectly healthy pod out forever.

## Your task

1. `kubectl -n shop get pods -l app=web` and `kubectl -n shop get endpoints web`.
2. `kubectl -n shop describe pod <a web pod>`: what does the probe failure say?
3. Fix the probe in `k8s/web.yaml` and apply. Keep a readiness probe: it's a good idea, just aimed wrong. The API pod should be able to reach `http://web` again.

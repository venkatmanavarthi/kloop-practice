# Write a Pod

A **Pod** is the smallest thing Kubernetes runs: one or more containers that share a network address and can share files. You rarely create pods directly (Deployments create them for you) but every Deployment's `template:` is a pod.

    apiVersion: v1
    kind: Pod
    metadata:
      name: hello
      namespace: shop
    spec:
      containers:
        - name: main
          image: busybox:1.36-musl
          command: ["sh", "-c", "echo started; sleep 3600"]

`kubectl apply -f`, then `kubectl -n shop get pod hello`, `describe pod hello` (the **Events** at the bottom say what happened: Scheduled, Pulled, Created, Started) and `logs hello`.

## Your task

Write `k8s/hello-pod.yaml` and apply it, so a pod called `hello` is running in `shop`.

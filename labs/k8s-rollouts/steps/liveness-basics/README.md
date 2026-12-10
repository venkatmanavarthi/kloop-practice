# Liveness probes restart containers

A **livenessProbe** asks a container "are you still working?" over and over. After `failureThreshold` failures in a row, the kubelet **kills and restarts** the container. It's for apps that hang without crashing. A probe can be an HTTP request, a TCP connect, or a command (`exec`) that must exit 0.

This pod makes itself unhealthy after 8 seconds:

    apiVersion: v1
    kind: Pod
    metadata: {name: alive, namespace: shop}
    spec:
      containers:
        - name: main
          image: busybox:1.36-musl
          command: ["sh", "-c", "touch /tmp/healthy; sleep 8; rm /tmp/healthy; sleep 3600"]
          livenessProbe:
            exec: {command: ["cat", "/tmp/healthy"]}
            periodSeconds: 2
            failureThreshold: 2

## Your task

Create it, and watch `kubectl -n shop get pod alive -w` and `kubectl -n shop describe pod alive` until it has been restarted.

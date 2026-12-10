# Init containers

**Init containers** run before a pod's main containers, one after another, and each must finish successfully before the next starts. They're for setup: waiting for a database, fetching config, preparing files. They share the pod's volumes with the main containers.

    apiVersion: v1
    kind: Pod
    metadata: {name: with-init, namespace: shop}
    spec:
      volumes:
        - {name: shared, emptyDir: {}}
      initContainers:
        - name: prepare
          image: busybox:1.36-musl
          command: ["sh", "-c", "echo prepared-by-init > /work/ready.txt"]
          volumeMounts: [{name: shared, mountPath: /work}]
      containers:
        - name: main
          image: busybox:1.36-musl
          command: ["sh", "-c", "cat /work/ready.txt; sleep 3600"]
          volumeMounts: [{name: shared, mountPath: /work}]

While init containers run, `kubectl get pods` shows `Init:0/1`.

## Your task

Create the pod `with-init`, and see the main container print what the init container wrote.

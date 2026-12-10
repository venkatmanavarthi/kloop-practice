# Claim some storage

A container's files vanish when it's replaced. For data that must last, a pod mounts a **PersistentVolumeClaim** (PVC): a request for storage ("1Gi, mounted by one node"). A **StorageClass** turns the claim into a real **PersistentVolume** (PV). This cluster's default class, `local-path`, does it when the first pod using the claim is scheduled.

    apiVersion: v1
    kind: PersistentVolumeClaim
    metadata: {name: notebook, namespace: shop}
    spec:
      accessModes: [ReadWriteOnce]
      resources: {requests: {storage: 16Mi}}
    ---
    apiVersion: v1
    kind: Pod
    metadata: {name: notebook, namespace: shop}
    spec:
      volumes:
        - name: data
          persistentVolumeClaim: {claimName: notebook}
      containers:
        - name: main
          image: busybox:1.36-musl
          command: ["sh", "-c", "date >> /data/visits.txt; sleep 3600"]
          volumeMounts: [{name: data, mountPath: /data}]

    kubectl -n shop get pvc,pv

## Your task

Create both, then delete and re-create the pod: `/data/visits.txt` should keep both visits.

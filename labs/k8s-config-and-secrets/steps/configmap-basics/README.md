# ConfigMaps

A **ConfigMap** holds settings as key-value pairs, apart from the image, so one image can run with different settings. Pods use it as environment variables or as files.

    kubectl -n shop create configmap greeting --from-literal=message="hello from a ConfigMap"
    kubectl -n shop get configmap greeting -o yaml

A pod reads a key into an environment variable with `valueFrom.configMapKeyRef`:

    env:
      - name: MESSAGE
        valueFrom:
          configMapKeyRef: {name: greeting, key: message}

## Your task

Create the ConfigMap `greeting`, and a pod `greeter` in `shop` that prints `$MESSAGE` from it.

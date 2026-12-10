# The password is wrong, but it's right

The api crash-loops with `password authentication failed`. The password in the Secret is the right one: someone checked it by decoding it.

Values under a Secret's `data:` are **base64**, and base64 encodes every byte, invisible ones too. `echo pg-9xT4k | base64` encodes the password *plus the newline* `echo` adds. Use `echo -n`, or `printf`, or put plain text under `stringData:` and let Kubernetes encode it.

## Your task

1. `kubectl -n shop logs deploy/api`. How long is the password it got?
2. Decode the Secret and look at every byte: `… | base64 -d | od -c`.
3. Fix `k8s/secret.yaml`, apply it, and get the api running.

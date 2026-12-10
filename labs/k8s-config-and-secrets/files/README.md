# The api's configuration

The api reads its password from the `db` Secret, and its settings from ConfigMaps.
It serves the settings it actually got:

    kubectl -n shop exec deploy/api -- wget -qO- localhost:8080/config.json
    kubectl -n shop exec deploy/api -- env | sort
    kubectl -n shop get secret db -o jsonpath='{.data.password}' | base64 -d | od -c
    kubectl -n shop logs deploy/api
    kubectl -n shop describe pod -l app=api

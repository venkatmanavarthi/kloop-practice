# Install a chart

A **chart** is a folder of templated Kubernetes manifests (`templates/`) plus default settings
(`values.yaml`) and a name and version (`Chart.yaml`). Helm renders the templates with the values,
applies the result, and records it as a **release**, with a numbered **revision** for every change.

    helm template NAME CHART           # render only: see what would be applied
    helm install NAME CHART -n NS      # render, apply, record revision 1
    helm -n NS list                    # releases, their status and chart version

Templates use Go templating: `{{ .Values.banner }}`, `{{ .Release.Name }}`, `{{ include ... }}`.

## Your task

1. Read `charts/shop/templates/deployment.yaml` and `values.yaml`, and render the chart with
   `helm template shop charts/shop`.
2. Install it as a release called `shop`, in the `shop` namespace.

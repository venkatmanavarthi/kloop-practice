# The upgrade that won't render

The chart now sets resource requests and limits, from `resources` in `values.yaml`, and its
version is 1.1.0. Upgrading to it fails before anything reaches the cluster:

    helm upgrade shop charts/shop -n shop -f values-prod.yaml
    Error: UPGRADE FAILED: YAML parse error on shop/templates/deployment.yaml: ...

Templates produce **text**, and only then is the text parsed as YAML. Most chart bugs are
whitespace: `toYaml` prints a block flush left, and `nindent N` starts a new line and indents every
line by N spaces. `helm template ... --debug` prints the rendered text even when it doesn't parse.

## Your task

Fix the chart, and upgrade the shop release to chart version 1.1.0 with production's values.

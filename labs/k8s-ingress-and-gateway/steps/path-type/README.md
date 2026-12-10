# The storefront's 404 on /api/orders

The new storefront calls its API on its own host, `shop.example/api/...`, so browsers don't need
cross-origin requests. Someone added an `/api` path to the `shop` Ingress. Yet
`./edge shop.example /api/orders` returns a 404 **from the storefront**.

Each path has a **pathType**:

- `Exact`: the path must match exactly: `/api` matches `/api` and nothing else.
- `Prefix`: matches the path and anything under it, element by element: `/api` matches `/api`
  and `/api/orders`, but not `/apiary`.

When several paths match, the longest wins. A request no path matches goes to the next rule that does.

## Your task

Send everything under `/api` on `shop.example` to the api, and keep everything else on the storefront.

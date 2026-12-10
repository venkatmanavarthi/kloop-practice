# The build can't find its own packages

The team is moving the service to the company's GitHub organisation. Someone started by renaming the module, opened a pull request, and went on holiday. Now nothing builds.

In Go, the **module path** in `go.mod` is the prefix of every import path inside the module. `example.com/inventory/internal/orders` means "the `internal/orders` folder of the module called `example.com/inventory`". If the module has another name, Go goes looking for a module it doesn't have.

## Your task

1. Run `go build ./...` and read the error. Which import can't be found, and why?
2. Compare the imports in `main.go` with the `module` line in `go.mod`.
3. Make them agree, so that `go run .` prints the stock report again. The migration isn't happening today, so either name is fine as long as they match.

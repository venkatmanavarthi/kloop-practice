# Works here, fails in CI

The tests pass on your machine. In CI they fail with `FileNotFoundError`, and nobody has changed the code in weeks. What did change: CI now runs the tests from the root of the company monorepo instead of from this project's folder.

A relative path like `open("data/prices.json")` is resolved against the **current working directory**: wherever the process was started, not where the Python file lives.

## Your task

1. Run `python -m unittest` from `/lab`, then `./ci.sh`, which starts the tests from `/` the way CI does.
2. Find the path that depends on where you run from.
3. Make the prices load from any working directory, without changing `ci.sh`.

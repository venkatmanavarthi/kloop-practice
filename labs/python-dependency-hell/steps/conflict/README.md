# ResolutionImpossible

The shop moved to `shopkit` 2.0 for its new cart API. Now `pip install -r requirements.txt` refuses to install anything.

Each package declares which versions of its own dependencies it works with. pip has to find **one** version of every package that satisfies **all** of those constraints at once. When there isn't one, it stops with `ResolutionImpossible` and names the packages that disagree.

## Your task

1. `python -m venv .venv && . .venv/bin/activate && pip install -r requirements.txt`. Read the conflict.
2. Find which published versions would work together (`ls /wheels`, `pip download --no-deps <pkg>==<version> -d /tmp/x` then look inside, or `pip install` a candidate and `pip show`).
3. Change `requirements.txt` so it installs and `python app.py` prints the total. Keep `shopkit` 2.0.

# A budget that protects nothing

Search has a PDB too: `minAvailable: 2`. Yet during last night's drain, all three search pods went
down together, and search was out for a minute.

A PDB only counts the pods its selector matches. A selector that matches nothing is perfectly
valid: the budget exists, `kubectl get pdb` lists it, and it protects no pod at all.

## Your task

1. `kubectl -n shop describe pdb search`, and compare with `kubectl -n shop get pods --show-labels`.
2. Make the search budget protect search: at least two of its three pods up during a drain.

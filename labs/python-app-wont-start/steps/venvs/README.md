# Virtual environments

A **virtual environment** (venv) is a folder with its own `python` and its own installed packages, so each project gets the versions it needs. It doesn't need activating: running `<venv>/bin/python` uses it. `source <venv>/bin/activate` only puts that folder first on your `PATH`.

    python3 -m venv demo-venv
    demo-venv/bin/python -c "import sys; print(sys.prefix)"     # the venv
    python3 -c "import sys; print(sys.prefix)"                  # the system Python
    source demo-venv/bin/activate && which python && deactivate

## Your task

Create a venv called `demo-venv` in the lab folder.

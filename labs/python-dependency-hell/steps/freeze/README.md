# Freezing an environment

`pip freeze` prints every installed package with its **exact** version, dependencies included, in requirements format. Saved to a file, it's a **lock**: installing from it later gives the same versions, whatever has been released since.

    learn-venv/bin/pip freeze
    learn-venv/bin/pip freeze > notes/learn-lock.txt
    python -m venv /tmp/again && /tmp/again/bin/pip install -r notes/learn-lock.txt

## Your task

Freeze `learn-venv` into `notes/learn-lock.txt`.

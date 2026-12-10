# How pip resolves

`pip install x` installs `x` **and everything it requires**, choosing versions that satisfy every requirement at once, or failing with `ResolutionImpossible`. `pip show` lists what a package requires and what requires it. This lab's packages come from a local folder of wheels, `/wheels` (see `/etc/pip.conf`).

    ls /wheels
    python -m venv learn-venv
    learn-venv/bin/pip install textfmt==2.0
    learn-venv/bin/pip show textfmt              # Requires: colorlib
    learn-venv/bin/pip list

## Your task

Make a venv `learn-venv` with `textfmt` 2.0 installed, and its dependency with it.

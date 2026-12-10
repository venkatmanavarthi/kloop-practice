# Dependency hell

The shop's dependencies come from a private package index (here, the folder `/wheels`;
pip is already configured to use it).

    ls /wheels                                  # every version that's published
    python -m venv .venv && . .venv/bin/activate
    pip install -r requirements.txt
    python app.py
    pip list
    pip show textfmt                            # what a package requires
    pip index versions textfmt                  # (pip may call this experimental)

CI always installs into a **fresh** virtualenv. The checks do the same.

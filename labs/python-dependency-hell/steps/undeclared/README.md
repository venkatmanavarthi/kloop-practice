# The import nobody declared

During a clean-up someone removed `colorlib` from `requirements.txt`: "textfmt pulls it in anyway". The next fresh install breaks.

A **transitive** dependency is installed because something else needs it. If your code imports it directly, you depend on it too, and you must declare it: the package that pulls it in today can drop it in any release. `textfmt` 2.1 did exactly that.

## Your task

1. Install fresh and run the app.
2. `pip show textfmt` in a fresh environment: what does it require now?
3. Fix `requirements.txt` so it lists everything `app.py` imports.

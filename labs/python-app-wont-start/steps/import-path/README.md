# Where imports come from

`import x` searches the folders in `sys.path`, in order, and takes the **first** match. The first entry is the folder of the script you ran (or the current folder, with `-c` or `-m`), so a file of yours can hide a module of the same name. Every module knows where it came from: `x.__file__`.

    python3 -c "import sys; print('\n'.join(sys.path))"
    python3 -c "import json; print(json.__file__)"
    python3 -m site

## Your task

Write the file the `json` module is loaded from, for the system `python3`, into `notes/json-path.txt`.

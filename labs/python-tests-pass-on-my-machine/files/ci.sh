#!/usr/bin/env bash
# Runs the tests the way CI does: from the root of the company monorepo (here, /),
# not from this project's folder.
set -e
cd /
python -m unittest discover -s /lab/tests -t /lab "$@"

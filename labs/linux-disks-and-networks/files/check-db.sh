#!/bin/bash
# Can the app reach its database?
if nc -z -w 2 db.internal 5432; then echo "db.internal:5432 is reachable"; else echo "can't reach db.internal:5432"; exit 1; fi

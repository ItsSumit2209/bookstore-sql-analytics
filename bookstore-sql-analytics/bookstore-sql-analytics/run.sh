#!/usr/bin/env bash
# Builds bookstore.db and runs all analytics queries.
set -e
rm -f bookstore.db
for f in sql/01_schema.sql sql/02_seed.sql sql/04_views.sql; do sqlite3 bookstore.db < "$f"; done
sqlite3 -header -column bookstore.db < sql/03_queries.sql
